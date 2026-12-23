module dut (input logic [31:0] a, output logic [31:0] o);
  typedef logic [0:7] e_t;
  e_t [0:1][1:0] v;
  assign v = a;
  assign o = v;
endmodule
