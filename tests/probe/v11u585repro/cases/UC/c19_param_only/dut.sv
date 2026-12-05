module top(output wire [31:0] o);
localparam logic [7:0] Q = 8'h5a;
assign o = $unsigned({Q});
endmodule
