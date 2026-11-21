module top(output int o);
  parameter int P = 4'b1010;
  assign o = P + 1;
endmodule
