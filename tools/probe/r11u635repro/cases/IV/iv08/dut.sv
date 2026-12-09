package p1;
  typedef struct packed {
    logic [7:0] high;
    logic [7:0] low;
  } word_t;
  word_t word;
endpackage
import p1::word;
module top(output logic [15:0] o);
  always_comb begin
    word.high = 8'hbb;
    o = word;
  end
endmodule
