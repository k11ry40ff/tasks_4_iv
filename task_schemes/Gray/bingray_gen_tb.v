`timescale 1ns/1ps

module bingray_gen_tb();

localparam WIDTH = 4;

reg clk_i;
reg rst_i;
reg is_binary;
reg [WIDTH-1:0] a_i;

wire [WIDTH-1:0] result_o;

bingray_gen #(
    .WIDTH(WIDTH)
) bingray_gen_inst (
    .clk_i (clk_i),
    .rst_i (rst_i),
    .is_binary (is_binary),
    .a_i (a_i),
    .result_o (result_o)
);

always begin 
    clk_i = 1'b0; #5;
    clk_i = 1'b1; #5;
end

initial begin
    $dumpvars;
    rst_i = 0;
    a_i = 0;
    is_binary = 0;


    #10;

    @(posedge clk_i); #1;
    a_i = 4'b1001;
    is_binary = 1;

    #20;
    rst_i = 1;
    #10;
    rst_i = 0;
    #5;

    @(posedge clk_i); #1;
    a_i = 4'b000;
    is_binary = 0;

    #50;
    $finish;
end
endmodule