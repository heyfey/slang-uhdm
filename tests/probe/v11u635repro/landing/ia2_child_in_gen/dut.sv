package p1;
  typedef struct packed {
    logic [7:0] high;
    logic [7:0] low;
  } word_t;
  word_t word;
endpackage
module c(output logic [15:0] o);
  import p1::word;
  always_comb begin
    word.high = 8'hbb;
    o = word;
  end
endmodule
module top(output logic [15:0] o);
  if (1) begin : g
    c u(o);
  end
endmodule
