package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module dut #(parameter type w_t = logic [1:0],
  parameter type bundle_t = enum w_t { EA, EB, EC })
  (input logic [11:0] f, output logic o);
  bundle_t b;
  assign o = b == EB;
endmodule
