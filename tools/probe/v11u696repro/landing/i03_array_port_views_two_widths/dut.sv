interface types; typedef struct packed { logic [3:0] d; } flit_t; logic q; endinterface
interface fi #(parameter int CH = 2) (types t);
  typedef t.flit_t flit_t;
  flit_t [CH-1:0] flit;
  logic [CH-1:0] v;
  modport receiver (input flit, v);
  modport sender (output flit, v);
endinterface
module mux #(parameter int N = 2) (types t, fi.receiver r [N], fi.sender s, output logic y [N]);
  for (genvar i = 0; i < N; ++i) begin : g
    assign y[i] = r[i].flit[0][0] ^ r[i].v[0];
  end
  assign s.flit[0] = r[0].flit[0];
  assign s.v = '0;
endmodule
module top (output logic y [2], output logic z [3]);
  types t ();
  fi #(.CH(1)) a [2] (t);
  fi #(.CH(3)) b [3] (t);
  fi #(.CH(1)) sa (t);
  fi sb (t);
  mux m0 (t, a, sa, y);
  mux #(.N(3)) m1 (.t(t), .r(b), .s(sb), .y(z));
endmodule
