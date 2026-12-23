module top(output wire [31:0] o);

assign o = $unsigned({int'(5), 4'h3});
endmodule
