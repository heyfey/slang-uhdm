module top(output wire [31:0] o);
localparam logic [3:0] Q = 4'h2;
assign o = $unsigned({4'(Q ? 3 : 4), 4'h3});
endmodule
