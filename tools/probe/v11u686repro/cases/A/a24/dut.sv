package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = union packed { logic [3:0] a; entry_t e; })
  (input logic [11:0] f, output logic o);
  bundle_t b;
  assign o = b.e.v;
endmodule
