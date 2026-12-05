module dut (input logic [15:0] a, output logic [31:0] o);
  typedef logic [3:0] e_t;
  e_t [1:0][1:0][1:0] v;
  always_comb begin v = '0; v[0][0][0] = a[3:0]; end
  assign o = v;
endmodule
