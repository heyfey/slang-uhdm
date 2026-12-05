module dut (input logic [15:0] a, output logic [63:0] o);
  typedef logic [15:0] w_t;
  typedef w_t [1:0] e_t;
  e_t [1:0][0:0] v;
  assign v = {a, a, a, a};
  assign o = v;
endmodule
