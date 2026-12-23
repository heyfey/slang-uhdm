module top(input logic [15:0] w, output logic [15:0] q);
  typedef logic [15:0] word_p;
  typedef word_p [0:0] data_t;
  data_t x;
  assign x = w;
  assign q = x;
endmodule
