module tb_traffic;
reg clk, rst;
wire green, yellow, red;
traffic dut(.clk(clk), .rst(rst), .green(green), .yellow(yellow), .red(red));

initial clk =0;
always #5 clk=~clk;

initial begin
    rst=1;
    @(posedge clk);
    #1; rst =0;
    repeat(15)begin
        @(posedge clk);
        #1 $display("t=%0t r=%b y=%b g=%b", $time, red, yellow, green);
    end 
    $finish;
end
endmodule


