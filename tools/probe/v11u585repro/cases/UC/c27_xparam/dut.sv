module top(output wire [31:0] o);
localparam logic [3:0] Q = 4'b10x1;
assign o = $unsigned({Q, 4'h3});
endmodule
