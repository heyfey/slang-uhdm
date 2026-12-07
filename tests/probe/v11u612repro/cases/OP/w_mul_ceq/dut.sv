module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = (A === B) * 7;
  assign o = P;
endmodule
