module tb;
reg [3:0]in;
wire [1:0]out;
wire valid;
integer i;
priority_encoder uut(.in(in), .out(out), .valid(valid));
initial begin
    $display("in | out valid");
    for(i=0;i<16;i++)begin
        in=i[3:0];
        #10;
        $display("%b | %b %b", in, out, valid);
    end 
    $finish;
end
endmodule