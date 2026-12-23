package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [1:0] k; struct packed { logic p; entry_t q; } in; })
  (input logic [11:0] f, output logic o);
  bundle_t b;
  assign o = b.in.q.v;
endmodule
