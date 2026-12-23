module top(output wire [31:0] o);
localparam logic signed [3:0] Q = -4'sd3;
assign o = $unsigned({unsigned'(Q), 4'h3});
endmodule
