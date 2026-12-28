module seq_detect(input clk, input rst, input din, output detected);
localparam s0 = 2'd0, s1 = 2'd1, s2 = 2'd2, s3 = 2'd3;
reg [1:0]state, next_state;

always@(posedge clk) begin
    if (rst)
    state <= s0;
    else
    state <= next_state;
end
always@(*) begin
    case(state)
    s0:next_state=din?s1:s0;
    s1:next_state=din?s1:s2;
    s2:next_state=din?s3:s0;
    s3:next_state=din?s1:s2;
    default:next_state=s0;
    endcase
end
assign detected=(state==s3);
endmodule