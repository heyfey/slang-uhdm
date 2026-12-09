package p1;
  typedef logic [15:0] word_t;
  word_t word;
endpackage

module top(output logic [15:0] o);
  import p1::word;
  always_comb begin
    word[3:0] = 4'hb;
    o = word;
  end
endmodule
