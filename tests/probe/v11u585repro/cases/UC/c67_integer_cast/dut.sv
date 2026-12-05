module top(output wire [63:0] o);

assign o = $unsigned({integer'(5), 4'h3});
endmodule
