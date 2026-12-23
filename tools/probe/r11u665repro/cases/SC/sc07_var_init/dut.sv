module top(output int o);
logic [15:0] a[1:0];
assign o = $high(a);
endmodule
