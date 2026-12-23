module top(output int o);
  localparam int p = 1'b1 + 1'b1;
  assign o = p;
endmodule
