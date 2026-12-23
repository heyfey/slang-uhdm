package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef logic [3:0] word_t;
endpackage
module dut #(parameter int N = 4)
  (input logic [23:0] f, output logic o);
  ap::entry_t [N-1:0] x;
  assign o = x[1].v;
endmodule
