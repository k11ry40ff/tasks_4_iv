module bingray_gen #(
    parameter WIDTH = 8
)(
    input clk_i,
    input rst_i,
    input is_binary,
    input [WIDTH-1:0] a_i,
    output reg [WIDTH-1:0] result_o
);

reg [WIDTH-1:0] tmp_res;

always @(posedge clk_i or posedge rst_i) begin
    if(rst_i) begin
        result_o <= 0;
    end else begin
        if (is_binary == 0) begin
            tmp_res[WIDTH-1] = a_i[WIDTH-1];
            for (int i = WIDTH-2; i >= 0; i--) begin
                tmp_res[i] = a_i[i] ^ tmp_res[i+1];
            end
            
            result_o <= tmp_res;
        end else begin
            result_o <= a_i ^ (a_i >> 1);
        end
    end
end

endmodule