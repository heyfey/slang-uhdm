
module top(input logic [63:0] r, output logic [63:0] o);
  typedef logic [15:0] word_p;
  typedef word_p [3:0] data_t;
  data_t arr;
  assign arr = r;
  assign o = arr;
endmodule
