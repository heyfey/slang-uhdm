module top(output wire [31:0] o);

assign o = $unsigned({signed'(4'h9), 4'h3});
endmodule
