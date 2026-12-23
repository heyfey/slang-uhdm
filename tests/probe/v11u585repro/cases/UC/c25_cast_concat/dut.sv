module top(output wire [31:0] o);

assign o = $unsigned({8'({4'h1, 4'h2}), 4'h3});
endmodule
