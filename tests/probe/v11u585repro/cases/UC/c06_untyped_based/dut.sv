module top(output wire [31:0] o);
localparam Q = 4'b1010;
assign o = $unsigned({Q, 4'h3});
endmodule
