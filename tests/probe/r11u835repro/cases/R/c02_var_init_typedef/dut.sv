module top(input logic [3:0] t, output logic [3:0] y);
  typedef logic [3:0] n_t;
  n_t x = 8'h42;
  assign y = x ^ t;
endmodule
