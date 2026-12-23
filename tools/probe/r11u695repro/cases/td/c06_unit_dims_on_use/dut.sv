typedef logic [15:0] word_p;
typedef word_p [0:0] data_t;
module top(input logic [63:0] r, output logic [63:0] o);
  data_t [3:0] arr;
  assign arr = r;
  assign o = arr;
endmodule
