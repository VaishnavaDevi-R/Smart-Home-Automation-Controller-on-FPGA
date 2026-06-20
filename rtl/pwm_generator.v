module pwm_generator #(
    parameter PWM_WIDTH = 8
)(
    input wire clk,
    input wire rst,
    input wire [PWM_WIDTH-1:0] duty_cycle,
    output reg pwm_out
);

reg [PWM_WIDTH-1:0] counter;

always @(posedge clk or posedge rst) begin
    if(rst)
        counter <= 0;
    else
        counter <= counter + 1'b1;
end

always @(posedge clk or posedge rst) begin
    if(rst)
        pwm_out <= 0;
    else
        pwm_out <= (counter < duty_cycle);
end

endmodule