package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t e; })
  (input logic [11:0] f, output logic o);
  bundle_t b;
  assign o = b.e.v;
endmodule
module top(input logic [11:0] f, output logic o0, output logic o1);
  typedef struct packed { logic [3:0] hdr; ap::entry_t e; } ov_t;
  dut u0(.f(f), .o(o0));
  dut #(.bundle_t(ov_t)) u1(.f(f), .o(o1));
endmodule
