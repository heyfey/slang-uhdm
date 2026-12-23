module dut(input logic [2:0] a, output logic [2:0] o);
  localparam int W = 3;
  typedef logic [W-1:0] q_t;
  q_t x;
  assign x = q_t'(a);
  assign o = x;
endmodule
