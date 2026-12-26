module tb;
    reg  clk, rst;
    wire clk_div2, clk_div4, clk_div8;

    clk_div uut (.clk(clk), .rst(rst),
                 .clk_div2(clk_div2), .clk_div4(clk_div4), .clk_div8(clk_div8));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $monitor("t=%0t div2=%b div4=%b div8=%b", $time, clk_div2, clk_div4, clk_div8);
        rst = 1;
        #12 rst = 0;
        #100 $finish;
    end
endmodule