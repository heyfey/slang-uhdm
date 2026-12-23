interface bus_if; logic [7:0] d; endinterface
module sub(bus_if b, output logic [7:0] q_o);
  assign q_o = b.d;
endmodule
module dut(input logic [1:0] k, output logic [7:0] o);
  bus_if bi [2] ();
  logic [15:0] arr [4];
  assign bi[0].d = arr[k][7:0];
  assign bi[1].d = arr[k][15:8];
  sub u (.b(bi[0]), .q_o(o));
endmodule
