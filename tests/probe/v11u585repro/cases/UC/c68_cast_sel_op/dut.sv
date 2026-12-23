module top(output wire [31:0] o);
localparam logic [7:0] Q = 8'hA5;
assign o = $unsigned({4'(Q[5:2] + 1), 4'h3});
endmodule
