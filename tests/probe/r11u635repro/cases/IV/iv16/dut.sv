package p1;
  typedef struct packed {
    logic [7:0] high;
    logic [7:0] low;
  } word_t;
  word_t word;
  wire word_t wn;
  word_t warr [2];
endpackage
module top(output logic [15:0] o);
  import p1::word;
  always_comb o = word;
endmodule
module top2(output logic [15:0] o);
  import p1::*;
  always_comb o = word;
endmodule
