interface bus_if #(parameter int W = 8, int V = 2);
  logic [W-1:0] d;
  logic [V-1:0] e;
endinterface
module dut (input logic [7:0] a, output logic [7:0] o, output logic [1:0] q);
  bus_if #(.W(8)) b ();
  assign b.d = a;
  assign b.e = a[1:0];
  assign o = b.d;
  assign q = b.e;
endmodule
