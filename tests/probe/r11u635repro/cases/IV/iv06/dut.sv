package p1;
  typedef enum logic [1:0] {A, B, C} word_t;
  word_t word;
endpackage

module top(output logic [1:0] o);
  import p1::word;
  always_comb begin
    o = word;
  end
endmodule
