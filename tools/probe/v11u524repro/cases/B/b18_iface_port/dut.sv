interface bus_if #(parameter type T = logic);
  T data;
  modport m (input data);
endinterface
module rd (bus_if.m b, output logic [7:0] q);
  assign q = b.data;
endmodule
module dut(input logic [7:0] d, output logic [7:0] q);
  bus_if #(logic [7:0]) b();
  assign b.data = d;
  rd u_rd (.b(b), .q(q));
endmodule
