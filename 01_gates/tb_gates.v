module tb;
    reg  a, b;
    wire y_and, y_or, y_xor, y_not_a;
    integer i;

    gates uut (.a(a), .b(b), .y_and(y_and), .y_or(y_or),
               .y_xor(y_xor), .y_not_a(y_not_a));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $display("a b | and or xor nota");
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i[1:0];
            #10;
            $display("%b %b |  %b   %b   %b    %b", a, b, y_and, y_or, y_xor, y_not_a);
        end
        $finish;
    end
endmodule
