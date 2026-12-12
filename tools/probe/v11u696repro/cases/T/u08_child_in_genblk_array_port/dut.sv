interface types; typedef struct packed { logic [3:0] d; } flit_t; logic q; endinterface
interface fi #(parameter int CH = 2) (types t);
  typedef t.flit_t flit_t;
  flit_t [CH-1:0] flit;
  modport receiver (input flit);
endinterface
module rx #(parameter int N = 2) (types t, fi.receiver r [N], output logic y [N]);
  for (genvar i = 0; i < N; ++i) begin : g
    assign y[i] = r[i].flit[0].d[0];
  end
endmodule
module top (output logic y [2], output logic z [2]);
  types t ();
  fi #(.CH(3)) a [2] (t);
  if (1) begin : gb
    rx u (t, a, y);
  end
  rx v (.t(t), .r(a), .y(z));
endmodule
