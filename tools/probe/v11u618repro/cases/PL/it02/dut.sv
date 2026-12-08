module top(output int o);
  parameter int P = 2/0;
  parameter int Q = P * 2;
  assign o = Q;
endmodule
