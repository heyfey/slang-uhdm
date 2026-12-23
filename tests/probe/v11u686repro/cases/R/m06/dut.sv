package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  localparam int K = 3;
endpackage
module dut (input logic [19:0] f, output logic o);
  localparam int K = 3;
  typedef struct packed { logic [7:0] hdr; ap::entry_t [K-1:0] arr; } bundle_t;
  bundle_t b;
  assign b = f;
  assign o = b.arr[1].v;
endmodule
