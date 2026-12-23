module tb;
reg [3:0]d;
wire p;
integer i;
parity uut (.d(d), .p(p));
initial begin
    $display("d | p");
    for(i=0;i<16;i++)begin
    d=i[3:0];
    #10;
    $display("%b | %b", d, p);
    end
    $finish;
end
endmodule