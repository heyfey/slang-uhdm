// pass 797: a module function written without a port list holds a typedef
module top;
  function int g;
    typedef bit [3:0] m_t;
    m_t v;
    v = 4'd3;
    return v;
  endfunction
endmodule
