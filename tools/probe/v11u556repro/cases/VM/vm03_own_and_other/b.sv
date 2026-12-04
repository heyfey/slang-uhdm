logic [3:0] label = 4'h9;
module top(output int o);
  m1 u1(.q());
  assign o = label;
endmodule
