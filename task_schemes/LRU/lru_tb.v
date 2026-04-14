`timescale 1ns/1ps

module lru_tb();

localparam WAY_NUM = 4;
localparam WIDTH = WAY_NUM * WAY_NUM;

reg [WAY_NUM-1:0] access_i;
reg [WIDTH-1:0] state_i;

wire [WIDTH-1:0] state_o;
wire [WAY_NUM-1:0] victim_o;

lru #(
    .WAY_NUM(WAY_NUM),
    .WIDTH(WIDTH)
) lru_inst (
    .access_i (access_i),
    .state_i (state_i),
    .state_o (state_o),
    .victim_o (victim_o)
);

initial begin
    $display("--- Start of Simulation ---");
    $monitor("Time: %0t | Access: %b | Victim: %b", $time, access_i, victim_o);

    $dumpvars;
    access_i = 4'b0000;
    state_i = 0;

    #10;
    if (victim_o == 4'b0001) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end

    #10;
    access_i = 4'b0001;

    #10;
    if (victim_o == 4'b0010) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end

    state_i = state_o;
    access_i = 0;

    #10;
    access_i = 4'b0010;

    #10;
    if (victim_o == 4'b0100) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end

    state_i = state_o;
    access_i = 0;

    #10;
    access_i = 4'b0001;

    #10;
    if (victim_o == 4'b0100) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end

    state_i = state_o;
    access_i = 0;

    #10;
    access_i = 4'b0100;

    #10;
    if (victim_o == 4'b1000) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end

    state_i = state_o;
    access_i = 0;

    #10;
    access_i = 4'b0000;

    #10;
    if (victim_o == 4'b1000) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end

    state_i = state_o;
    access_i = 0;

    #10;
    access_i = 4'b1000;

    #10;
    if (victim_o == 4'b0010) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end

    state_i = state_o;
    access_i = 0;

    #20;
    $display("--- End of Simulation ---");
    $finish;
end

endmodule