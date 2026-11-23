package pk;
  typedef logic [15:0] word_p;
  typedef word_p [1:0] data_t;
endpackage
module top(input logic [31:0] w, output logic [31:0] q);
  pk::data_t x;
  assign x = w;
  assign q = x;
endmodule
