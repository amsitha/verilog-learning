module tb;
reg [1:0]in;
wire [3:0]out;
integer i;

decoder uut (.in(in), .out(out));

initial begin
    $display("in | out");
    for (i=0;i<4;i++)begin
        in=i[1:0];
        #10;
        $display("%b | %b", in, out);
    end 
    $finish;
end
endmodule
