// pass 797: a package function written with an empty port list holds a typedef
package p;
  function int g();
    typedef bit [3:0] m_t;
    m_t v;
    v = 4'd3;
    return v;
  endfunction
endpackage
module top; endmodule
