module top #(parameter int N = 2) (input logic [31:0] w, output logic [31:0] q);
  typedef logic [15:0] word_p;
  typedef word_p [N-1:0] data_t;
  data_t x;
  assign x = w;
  assign q = x;
endmodule
