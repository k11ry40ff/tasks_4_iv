`timescale 1ns/1ps

module round_robin_tb();

localparam N = 4;

reg clk_i;
reg rst_i;
reg [N-1:0] request_i;
reg serviced_i;

wire [N-1:0] grant_o;

round_robin #(
    .N(N)
) round_robin_inst (
    .clk_i (clk_i),
    .rst_i (rst_i),
    .request_i (request_i),
    .serviced_i (serviced_i),
    .grant_o (grant_o)
);


always begin 
    clk_i = 1'b0; #5;
    clk_i = 1'b1; #5;
end

initial begin
    $display("--- Start of Simulation ---");
    $monitor("Time: %0t | Rst: %b | Req: %b | Serv: %b | Grant: %b", $time, rst_i, request_i, serviced_i, grant_o);

    $dumpvars;
    rst_i = 1;
    serviced_i = 0;
    request_i = 0;
    
    @(posedge clk_i); 
    $display("Zero Latency Check");
    rst_i = 0;
    #1;
    request_i = 4'b1111;

    #1;
    if (grant_o == 4'b0001) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end
        

    #5;
    $display("serviced_i Check");
    serviced_i = 1;
    
    @(posedge clk_i); #1;
    serviced_i = 0;

    #1;
    if (grant_o == 4'b0010) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end

    #5;
    serviced_i = 1;
    
    @(posedge clk_i); #1;
    serviced_i = 0;

    #5;
    serviced_i = 1;
    
    @(posedge clk_i); #1;
    serviced_i = 0;

    #10;
    $display("rst_i Check");
    rst_i = 1;
    request_i = 4'b0010;

     #1;
    if (grant_o == 4'b0010) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end
    
    @(posedge clk_i); #1;
    rst_i = 0;

    #5;
    $display("Zero Latency + request_i Change Check");
    serviced_i = 1;
    request_i = 4'b0100;

    #1;
    request_i = 4'b0000;
    
    #1;
    if (grant_o == 4'b0000) 
        $display("PASSED");
    else begin
        $display("FAILED");
        $fatal;
    end

    #20;
    $display("--- End of Simulation ---");    
    $finish;
end
endmodule