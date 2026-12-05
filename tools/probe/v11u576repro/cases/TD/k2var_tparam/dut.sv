module dut #(parameter type T = logic [31:0]) (input logic [15:0] a, output logic [63:0] o);
  typedef T e_t;
  e_t [1:0][0:0] v;
  assign v[0][0] = {a, a};
  assign v[1][0] = {a, a};
  assign o = v;
endmodule
