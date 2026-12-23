package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef logic [3:0] word_t;
endpackage
module sub #(parameter int N = 4)
  (input logic [23:0] f, output logic o);
  typedef struct packed { logic [7:0] hdr; ap::entry_t [N-1:0] arr; } bundle_t;
  bundle_t b;
  assign o = b.arr[1].v;
endmodule
module dut(input logic [23:0] f, output logic o1, output logic o2);
  sub u1(.f(f), .o(o1));
  sub #(.N(2)) u2(.f(f), .o(o2));
endmodule
