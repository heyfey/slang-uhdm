module top(output wire [31:0] o);
localparam logic [3:0] B = 4'h2; localparam logic [3:0] Q = B + 1;
assign o = $unsigned({Q, 4'h3});
endmodule
