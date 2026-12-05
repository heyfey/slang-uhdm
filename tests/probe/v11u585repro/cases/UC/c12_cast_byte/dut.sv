module top(output wire [31:0] o);

assign o = $unsigned({byte'(5), 4'h3});
endmodule
