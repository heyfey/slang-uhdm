package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f, output logic o);
  bundle_t b, c;
  assign b = f;
  always_comb c = f;
  assign o = b.arr[1].v ^ c.arr[0].v;
endmodule
