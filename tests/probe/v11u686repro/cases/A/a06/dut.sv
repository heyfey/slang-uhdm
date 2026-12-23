package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t e; })
  (input logic [11:0] f, output bundle_t pout, output logic o);
  bundle_t b;
  assign pout = f;
  assign o = b.e.v;
endmodule
