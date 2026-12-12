module dut #(parameter type bundle_t = struct packed { logic [7:0] hdr; logic [3:0] e; })
  (input logic [11:0] f, output logic o);
  bundle_t b;
  assign b[3:0] = f[3:0];
  assign o = b.e[0];
endmodule
