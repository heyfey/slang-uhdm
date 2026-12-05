module top(output wire [31:0] o);
localparam Q = 9;
assign o = $unsigned({4'(Q), 4'h3});
endmodule
