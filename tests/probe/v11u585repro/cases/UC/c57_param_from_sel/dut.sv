module top(output wire [31:0] o);
localparam logic [7:0] B = 8'hA5; localparam logic [3:0] Q = B[5:2];
assign o = $unsigned({Q, 4'h3});
endmodule
