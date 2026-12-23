interface bus_if #(parameter type T = logic);
  T data;
endinterface
module dut(input logic [7:0] d, output logic [7:0] q);
  bus_if #(logic [7:0]) b();
  assign b.data = d;
  assign q = b.data;
endmodule
