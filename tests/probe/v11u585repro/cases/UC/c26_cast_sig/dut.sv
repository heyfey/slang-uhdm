module top(output wire [31:0] o);
wire [3:0] s = 4'h1;
assign o = $unsigned({4'(s), 4'h3});
endmodule
