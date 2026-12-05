module top(output wire [63:0] o);
localparam logic [58:0] Q = 59'h123456789abcdef;
assign o = $unsigned({Q, 4'h3});
endmodule
