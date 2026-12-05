module top(output wire [31:0] o);
localparam logic [3:0] Q = 4'h5;
assign o = $unsigned({signed'(Q), 4'h3});
endmodule
