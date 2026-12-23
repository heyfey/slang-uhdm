package p1;
  typedef struct packed {
    logic [7:0] high;
    logic [7:0] low;
  } word_t;
  word_t word;
endpackage
module c(output logic [15:0] o);
  import p1::word;
  assign o = word;
endmodule
module top(output logic [15:0] o, p);
  c u0(o);
  c u1(p);
endmodule
