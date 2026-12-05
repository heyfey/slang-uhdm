module top(output wire [127:0] o);
localparam logic [60:0] Q = 61'h123456789abcdef;
assign o = $unsigned({Q, 4'h3});
endmodule
