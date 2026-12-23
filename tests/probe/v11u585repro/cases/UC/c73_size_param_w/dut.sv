module top(output wire [31:0] o);
localparam int W = 6;
assign o = $unsigned({W'(5), 4'h3});
endmodule
