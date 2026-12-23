module top();
  localparam int P [4] = '{2: 9, 3: 8, default: 0};
  int v = P[2];
endmodule
