module top(output int o);
  parameter int P = 64'hFFFF_FFFF_FFFF_FFFF;
  assign o = P;
endmodule
