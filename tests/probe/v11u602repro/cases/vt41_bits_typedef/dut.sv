module top(output logic o);
  typedef logic [1:0] t_t;
  localparam bit [$bits(t_t):0] P = 2'b01;
  assign o = P[0];
endmodule
