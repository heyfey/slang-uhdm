module top(output wire [31:0] o);
localparam logic [3:0] Q = 4'h2, R = 4'h7;
assign o = $unsigned({Q, R});
endmodule
