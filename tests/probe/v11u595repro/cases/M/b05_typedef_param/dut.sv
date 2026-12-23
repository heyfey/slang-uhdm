interface class Tp;
  parameter int W = 4;
  localparam int D = W * 2;
  typedef logic [W-1:0] word_t;
  pure virtual function word_t get();
endclass
module top;
endmodule
