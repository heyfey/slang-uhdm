package pk;
  class shared #(type T = int); T value; endclass
  class types;
    typedef shared#(byte) sh_t;
  endclass
endpackage
module top; initial begin pk::types::sh_t p = new; end endmodule
