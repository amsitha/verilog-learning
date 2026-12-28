module tb_counter4_check;
    reg clk, rst, en;
    wire [3:0] count;
    reg  [3:0] expected;
    integer errors;

    counter4 dut (.clk(clk), .rst(rst), .en(en), .count(count));

    initial clk = 0;
    always #5 clk = ~clk;

    // reference model
    always @(posedge clk) begin
        if (rst) expected <= 4'd0;
        else if (en) expected <= expected + 4'd1;
    end

    // checker (falling edge = outputs settled)
    always @(negedge clk) begin
        if (count !== expected) begin
            errors = errors + 1;
            $display("FAIL t=%0t count=%0d expected=%0d", $time, count, expected);
        end
    end

    initial begin
        errors = 0;
        rst = 1; en = 0;
        #12 rst = 0; en = 1;
        #200 en = 0;          // runs past 15 so wrap-around is tested
        #30  en = 1;
        #20  rst = 1;
        #10  rst = 0;
        #40;
        if (errors == 0) $display("PASS: all checks OK");
        else             $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule