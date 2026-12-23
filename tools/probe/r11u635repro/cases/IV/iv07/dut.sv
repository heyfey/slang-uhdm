package p0;
  typedef struct packed {
    logic [7:0] high;
    logic [7:0] low;
  } word_t;
endpackage
package p1;
  p0::word_t word;
endpackage

module top(output logic [15:0] o);
  import p1::word;
  always_comb begin
    word.high = 8'hbb;
    o = word;
  end
endmodule
