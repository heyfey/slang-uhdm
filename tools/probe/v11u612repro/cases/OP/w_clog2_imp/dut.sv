module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = $clog2((A -> B) + 4);
  assign o = P;
endmodule
