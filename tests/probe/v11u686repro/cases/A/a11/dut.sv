package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t e; })
  (input logic clk, input logic [11:0] f, output logic o);
  bundle_t b;
  bundle_t r;
  always_ff @(posedge clk) r <= f;
  assign o = b.e.v ^ r.e.v;
endmodule
