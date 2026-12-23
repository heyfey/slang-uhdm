interface types; typedef struct packed { logic [3:0] d; } flit_t; endinterface
interface fi #(parameter int CH = 2) (types t); typedef t.flit_t flit_t; flit_t [CH-1:0] flit; logic [CH-1:0] v; modport receiver (input flit, v); endinterface
module vc_mux (types t, fi.receiver r, output logic y);
  assign y = r.flit[0][0] ^ r.v[0];
endmodule
module top (output logic y);
  types t();
  fi #(.CH(1)) r(t);
  vc_mux dut (.t(t), .r(r), .y(y));
endmodule
