module tb;
reg a, b, c;
wire y;
integer i;
majority3 uut (.a(a), .b(b), .c(c), .y(y));

initial begin
    $display("a b c | y");
    for (i=0;i<8;i++) begin
        {a,b,c} = i[2:0];
        #10;
        $display("%b %b %b | %b", a, b, c, y);
    end
end
endmodule