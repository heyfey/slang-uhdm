module top(output wire [31:0] o);

assign o = $unsigned({4'(5), 4'h3});
endmodule
