module top(output wire [31:0] o);
localparam logic [3:0] Q = '{1'b1, 1'b0, 1'b0, 1'b1};
assign o = $unsigned({Q, 4'h3});
endmodule
