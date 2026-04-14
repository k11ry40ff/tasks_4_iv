module round_robin #(
    parameter N = 4
)(
    input clk_i,
    input rst_i,
    input [N-1:0] request_i,
    input serviced_i,
    output [N-1:0] grant_o
);

reg [N-1:0] mask_reg = {N{1'b1}};

always @(posedge clk_i) begin
    if (rst_i == 1) begin
        mask_reg <= {N{1'b1}};
    end else if (serviced_i == 1 && |grant_o) begin
        mask_reg <= ~((grant_o - 1) | grant_o);        
    end
end

wire [N-1:0] grant_after = (mask_reg & request_i) & -(mask_reg & request_i) ;
wire [N-1:0] grant_before = request_i & -request_i;

assign grant_o = (grant_after != 0) ? grant_after : grant_before;  

endmodule