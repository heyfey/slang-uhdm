package pk;
  class c;
    typedef bit [1:0] m_t;
    localparam m_t X = 2'd1;
    function int f(); return X; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
