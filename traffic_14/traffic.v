module traffic(input clk, input rst, output red, output yellow, output green);
localparam GREEN=2'd0, YELLOW=2'd1, RED=2'd2;
reg[1:0]state, next_state;
reg [3:0]timer;
always@(posedge clk)begin
    if(rst)begin
        state <= GREEN;
        timer <= 3'd0;
    end 
        else if (state != next_state)begin
        state  <= next_state;
        timer <= 3'd0;
        end else begin
        timer <= timer + 3'd1;
end
end
always@(*)begin
    next_state = state;
    case(state)
    GREEN: if(timer == 3'd4) next_state = YELLOW;
    YELLOW: if(timer == 3'd1) next_state = RED;
    RED: if(timer == 3'd3) next_state = GREEN;
    default: next_state= GREEN;
    endcase
end
assign green = (state == GREEN);
assign yellow = (state == YELLOW);
assign red = (state == RED);
endmodule