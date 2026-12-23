package p1;
  typedef struct packed {
    logic [7:0] high;
    logic [7:0] low;
  } word_t;
  word_t word;
  word_t other;
endpackage
module top(output logic [15:0] o, p);
  import p1::word;
  import p1::other;
  assign o = word;
  assign p = other;
endmodule
