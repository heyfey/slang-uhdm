package p;
  class b;
    typedef bit [1:0] m_t;
  endclass
  class c extends b;
    localparam int K = 1;
    localparam m_t D = K;
  endclass
endpackage
module top;
endmodule
