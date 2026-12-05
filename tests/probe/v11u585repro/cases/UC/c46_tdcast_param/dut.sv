module top(output wire [31:0] o);
typedef logic [5:0] t6; localparam logic [3:0] Q = 4'h9;
assign o = $unsigned({t6'(Q), 4'h3});
endmodule
