module top(output logic o);
  typedef logic [1:0] t_t;
  localparam bit [1:0] N = 2'b01;
  localparam bit [$bits(t_t):0] P = 3'b101;
  assign o = P[0];
endmodule
