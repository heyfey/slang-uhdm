module dut #(parameter type w_t = logic [7:0]) (input logic [31:0] a, output logic [31:0] o);
  typedef w_t [1:0] z_t;
  typedef z_t [1:0] a_t;
  a_t e;
  assign e = a;
  assign o = e;
endmodule
