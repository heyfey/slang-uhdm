// pass 797: a package function written without a port list holds a typedef inside a named block only
package p;
  function int g;
    int r;
    begin : b
      typedef bit [3:0] m_t;
      m_t v;
      v = 4'd3;
      r = v;
    end
    return r;
  endfunction
endpackage
module top; endmodule
