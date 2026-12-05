module top(output wire [31:0] o);
typedef bit [3:0] b4;
assign o = $unsigned({b4'(5), 4'h3});
endmodule
