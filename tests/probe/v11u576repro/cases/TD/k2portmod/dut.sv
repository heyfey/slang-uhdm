module dut #(parameter int W = 8) (input logic [W-1:0] a, output logic [4*W-1:0] o);
  typedef logic [W-1:0] e_t;
  e_t [1:0][1:0] v;
  assign v = {a, a, a, a};
  assign o = v;
endmodule
