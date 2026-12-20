package p;
  typedef bit [1:0] m_t;
  class c #(parameter m_t W = 2'b01);
  endclass
endpackage
module top;
  p::c #(2'b10) h; initial h = new;
endmodule
