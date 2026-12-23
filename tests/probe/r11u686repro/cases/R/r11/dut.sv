package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef logic [3:0] word_t;
endpackage
module dut #(parameter int N = 4)
  (input logic [23:0] f, output logic o);
  typedef struct packed { logic v; logic [2:0] pad; } e_t;
  typedef struct packed { logic [7:0] hdr; e_t [N-1:0] arr; } bundle_t;
  bundle_t b;
  assign o = b.arr[1].v;
endmodule
