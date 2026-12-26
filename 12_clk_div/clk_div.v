module clk_div (
    input  clk,
    input  rst,
    output clk_div2,
    output clk_div4,
    output clk_div8
);
    reg [2:0] cnt;

    always @(posedge clk) begin
        if (rst)
            cnt <= 3'd0;
        else
            cnt <= cnt + 3'd1;
    end

    assign clk_div2 = cnt[0];
    assign clk_div4 = cnt[1];
    assign clk_div8 = cnt[2];
endmodule