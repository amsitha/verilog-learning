module tb;
reg clk, rst, din;
wire [3:0]q;

shift4 uut (.clk(clk), .rst(rst), .din(din), .q(q));

initial clk=0;
always #5 clk = ~clk;

initial begin
    $monitor ("t=%0t din=%b rst=%b q=%b", $time, din, rst, q);
    rst=1; din=0;
    #10 rst=0; din=1;
    #10 din =0;
    #10 din =1;
    #10 din =1;
    #10 din =0;
    #30 $finish;
end
endmodule
