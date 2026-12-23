module dut #(parameter int Depth = 3) (input logic [3:0] a, output logic [3:0] b);
  typedef logic [Depth:0] w_t;
  w_t x;
  assign x = a;
  assign b = x;
endmodule
