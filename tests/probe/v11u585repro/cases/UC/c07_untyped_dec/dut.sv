module top(output wire [31:0] o);
localparam Q = 6;
assign o = $unsigned({Q, 4'h3});
endmodule
