module scene_controller(

    input wire [2:0] scene_select,

    output reg [7:0] scene_light,
    output reg [7:0] scene_fan

);

always @(*) begin

    case(scene_select)

        3'd0:
        begin
            scene_light = 0;
            scene_fan   = 0;
        end

        3'd1:
        begin
            scene_light = 255;
            scene_fan   = 120;
        end

        3'd2:
        begin
            scene_light = 80;
            scene_fan   = 80;
        end

        3'd3:
        begin
            scene_light = 255;
            scene_fan   = 255;
        end

        3'd4:
        begin
            scene_light = 0;
            scene_fan   = 0;
        end

        default:
        begin
            scene_light = 0;
            scene_fan   = 0;
        end

    endcase

end

endmodule