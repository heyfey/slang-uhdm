interface fi; logic [1:0][3:0] flit; logic [1:0] valid; modport rx (input flit, valid); endinterface
module c (fi.rx a [3], output logic [3:0] o [3], output logic [3:0] p);
  for (genvar i = 0; i < 3; ++i) begin : g
    assign o[i] = a[i].flit[0];
  end
  assign p = a[1].flit[1];
endmodule
module top #(parameter int P = 1) (input logic [1:0] sel, output logic [3:0] y [8],
    output logic [3:0] q0 [3], output logic [3:0] q1 [3], output logic [3:0] p0, p1, output logic z);
  fi r [3] ();
  localparam int L = 2;
  for (genvar i = 0; i < 3; ++i) begin : g
    assign y[i] = r[i].flit[1];
    always_comb r[i].valid = sel;
    for (genvar j = 0; j < 2; ++j) begin : h
      always_comb r[i].flit[j] = {sel, sel};
    end
  end
  assign y[3] = r[P].flit[0];
  assign y[4] = r[L].flit[P];
  assign y[5] = r[0].flit[0];
  assign y[6] = r[P+1].flit[0];
  assign y[7] = r[L].flit[1] ^ r[P].flit[L-1];
  assign z = r[P].valid[0];
  c u0 (.a(r), .o(q0), .p(p0));
  c u1 (.a(r), .o(q1), .p(p1));
endmodule
