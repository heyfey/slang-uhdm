module top(output wire [31:0] o);
localparam logic [3:0] Q = 4'h9;
assign o = $unsigned({shortint'(Q), 4'h3});
endmodule
