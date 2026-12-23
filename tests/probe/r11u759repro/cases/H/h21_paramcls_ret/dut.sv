package p;
  class c #(int W = 1);
    typedef bit [1:0] m_t;
    function m_t f(); return 2'b01; endfunction
  endclass
endpackage
module top;
  p::c #(2) h; initial h = new;
endmodule
