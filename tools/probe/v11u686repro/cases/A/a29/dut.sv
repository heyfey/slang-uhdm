package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t e; })
  (input logic [11:0] f, output logic o);
  bundle_t b;
  bundle_t c;
  if (1) begin : g
    bundle_t gs;
  end
  assign o = b.e.v ^ c.e.v ^ g.gs.e.v;
endmodule
