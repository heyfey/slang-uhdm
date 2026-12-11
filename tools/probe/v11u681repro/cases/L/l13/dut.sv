package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
interface ifc #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f);
  bundle_t b;
  assign b = f;
endinterface
module top(input logic [23:0] f, output logic o);
  ifc i(.f(f));
  assign o = i.b.arr[1].v;
endmodule
