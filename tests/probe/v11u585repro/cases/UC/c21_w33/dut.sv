module top(output wire [31:0] o);
localparam logic [28:0] Q = 29'h1234567;
assign o = $unsigned({Q, 4'h3});
endmodule
