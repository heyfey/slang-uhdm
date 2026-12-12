package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
module dut #(parameter int N = 4,
  parameter type bundle_t = struct packed { logic [7:0] hdr; ap::entry_t [N-1:0] arr; })
  (input logic [23:0] f, output logic o);
  bundle_t b;
  assign o = b.arr[1].v;
endmodule
