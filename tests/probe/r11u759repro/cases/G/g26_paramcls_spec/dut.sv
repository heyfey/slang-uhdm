package p;
  class c #(int W = 1);
    typedef bit [1:0] m_t;
    localparam m_t D = 2'b01;
  endclass
endpackage
module top;
  p::c #(2) h; p::c #(3) g;
  initial begin h = new; g = new; end
endmodule
