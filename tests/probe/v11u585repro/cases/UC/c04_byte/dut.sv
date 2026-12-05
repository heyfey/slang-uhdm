module top(output wire [31:0] o);
localparam byte Q = 8'h21;
assign o = $unsigned({Q, 4'h3});
endmodule
