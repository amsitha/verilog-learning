module tb;
reg [3:0]d;
reg [1:0]sel;
wire y;
integer i;

mux4 uut(.d(d), .sel(sel), .y(y));

initial begin
    d = 4'b1010;
    $display ("sel | y");
    for (i=0; i<4; i++) begin
        sel=i[1:0];
        #10;
        $display("%b | %b", sel, y);
    end
    $finish;
end
endmodule