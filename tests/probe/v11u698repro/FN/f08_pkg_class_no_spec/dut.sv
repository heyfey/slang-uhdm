package pk;
  class shared #(type T = int); T value; endclass
endpackage
module top; initial begin pk::shared p = new; end endmodule
