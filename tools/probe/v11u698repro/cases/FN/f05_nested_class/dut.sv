class outer;
  class shared #(type T = int); T value; endclass
  typedef shared#(byte) sh_t;
  sh_t h;
endclass
module top; initial begin outer o = new; end endmodule
