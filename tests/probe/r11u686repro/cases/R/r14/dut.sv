package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef logic [3:0] word_t;
endpackage
package bp;
  parameter int N = 4;
  typedef struct packed { logic [7:0] hdr; ap::entry_t [N-1:0] arr; } bundle_t;
endpackage
module dut (input logic [23:0] f, output logic o);
  bp::bundle_t b;
  assign o = b.arr[1].v;
endmodule
