module top(output int o);
  logic u [0:3];
  assign o = $bits(u[2]);
endmodule
