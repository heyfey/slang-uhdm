interface bus_if #(parameter int W = 8, type T = logic [W-1:0]);
  T d;
endinterface
module dut (input logic [7:0] a, output logic [7:0] o);
  bus_if #(.W(8)) b ();
  assign b.d = a;
  assign o = b.d;
endmodule
