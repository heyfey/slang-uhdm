package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
interface ifc #(parameter int N = 4);
  typedef struct packed { logic [7:0] hdr; ap::entry_t [N-1:0] arr; } bundle_t;
  bundle_t b;
endinterface
module dut (input logic [23:0] f, output logic o);
  ifc u ();
  assign u.b = f;
  assign o = u.b.arr[1].v;
endmodule
