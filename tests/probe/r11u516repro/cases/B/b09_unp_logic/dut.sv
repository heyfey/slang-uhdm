module top(output int o);
  logic [5:0] u [0:3];
  assign o = $bits(u[2]);
endmodule
