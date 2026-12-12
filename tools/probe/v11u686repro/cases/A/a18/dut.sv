module dut #(parameter type bundle_t = struct packed { logic [7:0] hdr; logic [3:0] e; })
  (f, o, p);
  input logic [11:0] f;
  output logic o;
  bundle_t b;
  input bundle_t p;
  assign o = b.e[0] ^ p.e[0];
endmodule
