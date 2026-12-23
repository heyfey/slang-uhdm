package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic [1:0] pad; } e2_t;
endpackage
interface ifc #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t e; });
  bundle_t b;
endinterface
module dut (input logic [11:0] f, output logic o);
  ifc i();
  assign i.b = f;
  assign o = i.b.e.v;
endmodule
