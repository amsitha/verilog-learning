module tb;
reg clk, rst, d;
wire q;

dff uut(.clk(clk), .rst(rst), .d(d), .q(q));

initial clk = 0;
always #5 clk = ~ clk;

initial begin
    $monitor("t=%0t rst=%b d=%b q=%b", $time, rst, d, q);
    rst=1; d=0;
    #12 rst=0; d=1;
    #10 d=0;
    #10 d=1;
    #10 d=1;
    #10 $finish;
end
endmodule