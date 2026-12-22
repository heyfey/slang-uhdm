// pass 797: a class method written without a port list holds a typedef
package p;
  class c;
    function int g;
      typedef bit [3:0] m_t;
      m_t v;
      v = 4'd3;
      return v;
    endfunction
  endclass
endpackage
module top; endmodule
