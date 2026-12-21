module tb;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;

    adder4 uut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        a = 4'd3;  b = 4'd4;  cin = 0; #10; $display("%d + %d + %b = %d carry %b", a, b, cin, sum, cout);
        a = 4'd9;  b = 4'd7;  cin = 0; #10; $display("%d + %d + %b = %d carry %b", a, b, cin, sum, cout);
        a = 4'd15; b = 4'd1;  cin = 0; #10; $display("%d + %d + %b = %d carry %b", a, b, cin, sum, cout);
        a = 4'd15; b = 4'd15; cin = 1; #10; $display("%d + %d + %b = %d carry %b", a, b, cin, sum, cout);
        $finish;
    end
endmodule
