// pass 564 verifier grid V m16_ovr_ifaceport (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
interface bus_if; logic [3:0] d; endinterface
module child #(parameter int W = 8) (bus_if b, input logic [W-1:0] a, output logic [3:0] w);
  if (type(a) == type(logic [7:0])) begin : g_a
    assign w = b.d;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
module dut(output logic [3:0] w);
  bus_if bi();
  child #(.W(4)) u(.b(bi), .a(4'h1), .w(w));
endmodule
