module top(output wire [63:0] o);

assign o = $unsigned({int'(5), 4'h3});
endmodule
