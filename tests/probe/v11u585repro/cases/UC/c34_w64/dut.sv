module top(output wire [63:0] o);
localparam logic [59:0] Q = 60'h123456789abcdef;
assign o = $unsigned({Q, 4'h3});
endmodule
