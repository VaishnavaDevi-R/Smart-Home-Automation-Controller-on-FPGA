module smart_home_controller(

    input wire clk,
    input wire rst,

    input wire motion_detected,
    input wire dark_room,
    input wire high_temperature,

    input wire timeout,

    input wire [7:0] scene_light,
    input wire [7:0] scene_fan,

    output reg [7:0] light_level,
    output reg [7:0] fan_speed,
    output reg energy_save

);

    //--------------------------------------------------
    // State Encoding
    //--------------------------------------------------

    localparam IDLE        = 3'd0;
    localparam AUTO_LIGHT  = 3'd1;
    localparam AUTO_FAN    = 3'd2;
    localparam SCENE_MODE  = 3'd3;
    localparam ENERGY_SAVE = 3'd4;

    reg [2:0] state;
    reg [2:0] next_state;

    //--------------------------------------------------
    // State Register
    //--------------------------------------------------

    always @(posedge clk or posedge rst) begin
        if(rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    //--------------------------------------------------
    // Next State Logic
    //--------------------------------------------------

    always @(*) begin

        next_state = state;

        case(state)

            //--------------------------------------------------
            // IDLE
            //--------------------------------------------------

            IDLE:
            begin
                if(scene_light != 0 || scene_fan != 0)
                    next_state = SCENE_MODE;

                else if(motion_detected && dark_room)
                    next_state = AUTO_LIGHT;

                else if(high_temperature)
                    next_state = AUTO_FAN;

                else if(!motion_detected &&
                        !high_temperature &&
                        scene_light == 0 &&
                        scene_fan == 0)
                    next_state = ENERGY_SAVE;

                else
                    next_state = IDLE;
            end

            //--------------------------------------------------
            // AUTO LIGHT
            //--------------------------------------------------

            AUTO_LIGHT:
            begin
                if(scene_light != 0 || scene_fan != 0)
                    next_state = SCENE_MODE;

                else if(high_temperature)
                    next_state = AUTO_FAN;

                else if(timeout)
                    next_state = ENERGY_SAVE;

                else
                    next_state = AUTO_LIGHT;
            end

            //--------------------------------------------------
            // AUTO FAN
            //--------------------------------------------------

            AUTO_FAN:
            begin
                if(scene_light != 0 || scene_fan != 0)
                    next_state = SCENE_MODE;

                else if(!high_temperature)
                    next_state = IDLE;

                else
                    next_state = AUTO_FAN;
            end

            //--------------------------------------------------
            // SCENE MODE
            //--------------------------------------------------

            SCENE_MODE:
            begin
                if(scene_light == 0 && scene_fan == 0)
                    next_state = IDLE;
                else
                    next_state = SCENE_MODE;
            end

            //--------------------------------------------------
            // ENERGY SAVE
            //--------------------------------------------------

            ENERGY_SAVE:
            begin
                if(scene_light != 0 || scene_fan != 0)
                    next_state = SCENE_MODE;

                else if(motion_detected && dark_room)
                    next_state = AUTO_LIGHT;

                else if(high_temperature)
                    next_state = AUTO_FAN;

                else
                    next_state = ENERGY_SAVE;
            end

            //--------------------------------------------------

            default:
                next_state = IDLE;

        endcase

    end

    //--------------------------------------------------
    // Output Logic
    //--------------------------------------------------

    always @(*) begin

        light_level = 8'd0;
        fan_speed   = 8'd0;
        energy_save = 1'b0;

        case(state)

            //--------------------------------------------------
            // IDLE
            //--------------------------------------------------

            IDLE:
            begin
                light_level = 8'd0;
                fan_speed   = 8'd0;
                energy_save = 1'b0;
            end

            //--------------------------------------------------
            // AUTO LIGHT
            //--------------------------------------------------

            AUTO_LIGHT:
            begin
                light_level = 8'd255;
                fan_speed   = 8'd0;
                energy_save = 1'b0;
            end

            //--------------------------------------------------
            // AUTO FAN
            //--------------------------------------------------

            AUTO_FAN:
            begin
                light_level = 8'd0;
                fan_speed   = 8'd200;
                energy_save = 1'b0;
            end

            //--------------------------------------------------
            // SCENE MODE
            //--------------------------------------------------

            SCENE_MODE:
            begin
                light_level = scene_light;
                fan_speed   = scene_fan;
                energy_save = 1'b0;
            end

            //--------------------------------------------------
            // ENERGY SAVE
            //--------------------------------------------------

            ENERGY_SAVE:
            begin
                light_level = 8'd0;
                fan_speed   = 8'd0;
                energy_save = 1'b1;
            end

            //--------------------------------------------------

            default:
            begin
                light_level = 8'd0;
                fan_speed   = 8'd0;
                energy_save = 1'b0;
            end

        endcase

    end

endmodule