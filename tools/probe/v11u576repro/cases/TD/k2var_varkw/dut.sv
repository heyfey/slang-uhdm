module dut (input logic [15:0] a, output logic [63:0] o);
  typedef logic [31:0] e_t;
  var e_t [1:0][0:0] v;
  assign v[0][0] = {a, a};
  assign v[1][0] = {a, a};
  assign o = v;
endmodule
