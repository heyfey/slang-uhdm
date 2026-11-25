module dut #(parameter int Depth = 8) (input logic [3:0] a, output logic [3:0] b);
  typedef logic [$clog2(Depth)-1:0] w_t;
  w_t x;
  assign x = a;
  assign b = x;
endmodule
