module dut #(parameter type T = logic [7:0]) (input logic [31:0] a, output logic [31:0] o);
  assign o = {<<T{a}};
endmodule
