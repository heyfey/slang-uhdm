package tk;
  typedef logic [7:0] e_t;
  typedef e_t [1:0][1:0] q_t;
endpackage
module dut (input logic [31:0] a, output logic [31:0] o);
  tk::q_t v;
  assign v = a;
  assign o = v;
endmodule
