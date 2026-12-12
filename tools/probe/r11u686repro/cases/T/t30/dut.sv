package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [1:0] e; })
  (input logic [15:0] f, output logic o);
  bundle_t b;
  var bundle_t c = f;
  assign o = b.hdr[0] ^ c.hdr[0];
endmodule
