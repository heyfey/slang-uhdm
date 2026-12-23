module top(output int o);
  localparam integer A = 5, B = 3;
  localparam integer P = A -> B;
  assign o = P;
endmodule
