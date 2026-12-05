module top(output wire [31:0] o);
typedef logic [3:0] e_t;
assign o = $unsigned({e_t'(5), 4'h3});
endmodule
