// pass 797: a package void function written without a port list holds a typedef
package p;
  int q;
  function void g;
    typedef bit [3:0] m_t;
    m_t v;
    v = 4'd3;
    q = v;
  endfunction
endpackage
module top; endmodule
