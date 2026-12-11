module dut (input logic [23:0] a, output logic [23:0] o);
  typedef logic [5:0] W;
  assign o = {<<W{a}};
endmodule
