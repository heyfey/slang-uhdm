package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
module sub #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f, output logic o);
  bundle_t b;
  always_comb b = f;
  assign o = b.arr[1].v;
endmodule
module dut(input logic [23:0] f, output logic o1, output logic o2);
  sub u1(.f(f), .o(o1));
  sub #(.entry_t(ap::e2_t)) u2(.f(f), .o(o2));
endmodule
