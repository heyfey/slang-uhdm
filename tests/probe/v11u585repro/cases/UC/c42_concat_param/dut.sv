module top(output wire [31:0] o);
localparam logic [7:0] Q = {4'h1, 4'h2};
assign o = $unsigned({Q, 4'h3});
endmodule
