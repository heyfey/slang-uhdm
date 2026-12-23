interface fi #(parameter int CH = 2); logic [CH-1:0] flit; modport receiver (input flit); endinterface
module vc_mux (fi.receiver r[2], output logic y);
  assign y = r[0].flit[0];
endmodule
module top (output logic y);
  fi #(.CH(1)) r[2]();
  vc_mux dut (.r(r), .y(y));
endmodule
