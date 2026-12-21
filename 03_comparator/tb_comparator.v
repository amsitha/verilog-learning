module tb;
    reg [1:0] a;
    reg [1:0] b;
    wire eq;
    wire gt;
    wire lt;
    integer i;

    comparator uut (
        .a(a),
        .b(b),
        .eq(eq),
        .gt(gt),
        .lt(lt)
    );

    initial begin
       $display ("a b | eq gt lt");
       for(i=0; i<16; i++) begin
        {a,b} = i [3:0];
        #10;
        $display ("%b %b | %b  %b  %b", a, b, eq, gt, lt);
       end  
       $finish;
    end
endmodule   