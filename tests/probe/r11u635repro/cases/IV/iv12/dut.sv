package p1;
  typedef struct packed {
    logic [7:0] high;
    logic [7:0] low;
  } word_t;
  word_t word;
  wire word_t wn;
  word_t warr [2];
endpackage
interface ifc;
  import p1::word;
  logic [15:0] o;
  always_comb o = word;
endinterface
module top(output logic [15:0] o);
  ifc u();
  assign o = u.o;
endmodule
