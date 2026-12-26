module tb;
reg rst, clk, en;
wire [3:0]count;

counter4 uut (.rst(rst), .clk(clk), .en(en), .count(count));

initial clk=0;
always #5 clk=~clk;

initial begin
    $monitor("t=%0t rst=%b en=%b count=%0d", $time, rst, en, count);
    rst=1; en=0;
    #12 rst=0; en=1;
    #50 en=0;
    #20 en=1;
   #30 rst=1;
   #10 rst=0;
  #30 $finish;
end
endmodule