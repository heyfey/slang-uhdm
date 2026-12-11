module dut #(parameter type W = logic [5:0]) (input logic [23:0] a, output logic [23:0] o);
  assign o = {<<W{a}};
endmodule
