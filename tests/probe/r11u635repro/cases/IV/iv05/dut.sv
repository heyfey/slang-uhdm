package p1;
  typedef struct packed {
    logic [7:0] high;
    int low;
  } word_t;
  word_t word;
endpackage

module top(output logic [39:0] o);
  import p1::word;
  always_comb begin
    word.high = 8'hbb;
    o = word;
  end
endmodule
