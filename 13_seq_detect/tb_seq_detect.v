module tb_seq_detect;
reg clk, rst, din;
wire detected;
seq_detect dut(.clk(clk), .rst(rst), .din(din), .detected(detected));
initial clk=0;
always #5 clk=~clk;
task send;
input b;
begin
    din=b;
    @(posedge clk);
    #1 $display("din=%b state=%0d detected=%b", b, dut.state, detected);
end
endtask
    initial begin
        rst = 1; din = 0;
        @(posedge clk); #1 rst = 0;
        send(1); send(1); send(0); send(1); send(0); send(1);
        send(0); send(0); send(1); send(0); send(1);
        $finish;
    end
endmodule