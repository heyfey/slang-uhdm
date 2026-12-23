module top(output int o);
  logic [3:0][7:0] pk;
  assign o = $bits(pk[1]);
endmodule
