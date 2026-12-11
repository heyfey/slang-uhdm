module dut #(parameter int W = 6) (input logic [23:0] a, output logic [23:0] o);
  assign o = {<<W{a}};
endmodule
