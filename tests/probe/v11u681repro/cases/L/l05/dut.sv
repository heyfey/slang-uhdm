package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f, input logic s, output logic o);
  bundle_t c;
  bundle_t b;
  always_comb c = f;
  assign b = c;
  assign o = b.arr[1].v;
endmodule
module top(input logic [23:0] f, input logic s, output logic o);
  dut u(.f(f), .s(s), .o(o));
endmodule
