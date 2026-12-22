// pass 797: a package function written without a port list, an input item first, holds a typedef
package p;
  function int g;
    input int a;
    typedef bit [3:0] m_t;
    m_t v;
    v = a[3:0];
    return v;
  endfunction
endpackage
module top; endmodule
