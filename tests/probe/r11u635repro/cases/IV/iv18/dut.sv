package p1;
  typedef struct packed {
    logic [7:0] high;
    logic [7:0] low;
  } word_t;
  wire word_t word;
endpackage

module top(output logic [15:0] o);
  import p1::word;
  assign o = word;
endmodule
