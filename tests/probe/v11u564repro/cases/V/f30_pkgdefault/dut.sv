// pass 564 verifier grid V f30_pkgdefault (§ typeOpEqualityFolds564); README: tools/probe/v11u564repro/README.md
package p;
  localparam int N = 8;
endpackage
module child #(parameter int W = p::N) (output logic [3:0] w);
  logic [W-1:0] x;
  if (type(x) != type(logic [7:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
module dut(output logic [3:0] w1, w2);
  child #(.W(3)) u1(.w(w1));
  child u2(.w(w2));
endmodule
