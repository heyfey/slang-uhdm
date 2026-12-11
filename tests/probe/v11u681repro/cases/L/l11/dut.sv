package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic w; } small_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f, output logic o);
  bundle_t b;
  assign b = f;
  assign o = b.arr[1].v;
endmodule
module top(input logic [23:0] f, output logic o0, output logic o1);
  dut u0(.f(f), .o(o0));
  dut #(.entry_t(ap::small_t)) u1(.f(f), .o(o1));
endmodule
