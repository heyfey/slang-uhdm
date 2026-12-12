interface types; typedef struct packed { logic [3:0] d; } flit_t; endinterface
interface fi #(parameter int CH = 2) (types t); typedef t.flit_t flit_t; flit_t [CH-1:0] flit; modport receiver (input flit); endinterface
module vc_mux (types t, fi.receiver r[2], output logic y);
  assign y = r[1].flit[0][0];
endmodule
module top (output logic [2:0] y);
  types t();
  fi #(.CH(1)) r[2](t);
  for (genvar k = 0; k < 3; ++k) begin : g
    vc_mux dut (.t(t), .r(r), .y(y[k]));
  end
endmodule
