module dut (input logic [15:0] a, output logic [31:0] o);
  typedef logic [7:0] e_t;
  e_t [1:0][1:0] v [2];
  assign v[0] = {a, a};
  assign v[1] = {a, a};
  assign o = v[0];
endmodule
