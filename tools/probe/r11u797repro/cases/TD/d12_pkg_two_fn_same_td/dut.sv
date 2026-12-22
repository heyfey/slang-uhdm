// pass 797: two package functions written without a port list hold a typedef of the same name
package p;
  function int g;
    typedef bit [3:0] m_t;
    m_t v;
    v = 4'd3;
    return v;
  endfunction
  function int h;
    typedef bit [5:0] m_t;
    m_t v;
    v = 6'd9;
    return v;
  endfunction
endpackage
module top; endmodule
