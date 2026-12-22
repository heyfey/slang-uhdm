// pass 797: an automatic package function written without a port list holds a typedef
package p;
  function automatic int g;
    typedef bit [3:0] m_t;
    m_t v;
    v = 4'd3;
    return v;
  endfunction
endpackage
module top; endmodule
