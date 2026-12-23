module top(output int o);
localparam logic [3:0] Q = 4'h9;
assign o = $unsigned({Q, 4'h3});
endmodule
