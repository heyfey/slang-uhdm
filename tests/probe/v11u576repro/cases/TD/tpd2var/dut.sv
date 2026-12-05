module dut #(parameter type T = logic [7:0]) (input logic [31:0] a, output logic [31:0] o);
  T [1:0][1:0] v;
  assign v = a;
  assign o = v;
endmodule
