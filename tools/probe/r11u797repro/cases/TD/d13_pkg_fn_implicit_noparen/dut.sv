// pass 797: a package function with an implicit return type written without a port list holds a typedef
package p;
  function [3:0] g;
    typedef bit [3:0] m_t;
    m_t v;
    v = 4'd3;
    g = v;
  endfunction
endpackage
module top; endmodule
