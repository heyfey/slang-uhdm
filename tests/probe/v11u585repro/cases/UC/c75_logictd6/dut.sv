module top(output wire [31:0] o);
typedef logic [5:0] t6;
assign o = $unsigned({t6'(5), 4'h3});
endmodule
