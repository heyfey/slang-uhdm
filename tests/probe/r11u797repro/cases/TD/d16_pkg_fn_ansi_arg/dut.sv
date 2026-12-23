// pass 797: a package function with an ANSI port list holds a typedef (control of d15)
package p;
  function int g(input int a);
    typedef bit [3:0] m_t;
    m_t v;
    v = a[3:0];
    return v;
  endfunction
endpackage
module top; endmodule
