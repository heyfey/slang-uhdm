module top(output wire [31:0] o);
localparam integer Q = 9;
assign o = $unsigned({Q, 4'h3});
endmodule
