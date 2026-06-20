module timer #(
    parameter COUNT_MAX = 50
)(
    input wire clk,
    input wire rst,
    input wire enable,
    output reg timeout
);

reg [31:0] count;

always @(posedge clk or posedge rst) begin

    if(rst) begin
        count <= 0;
        timeout <= 0;
    end
    else if(enable) begin

        if(count >= COUNT_MAX) begin
            timeout <= 1;
            count <= count;
        end
        else begin
            count <= count + 1;
            timeout <= 0;
        end

    end
    else begin
        count <= 0;
        timeout <= 0;
    end

end

endmodule