// pass 797: an interface function written without a port list holds a typedef
interface ifc;
  function int g;
    typedef bit [3:0] m_t;
    m_t v;
    v = 4'd3;
    return v;
  endfunction
endinterface
module top; ifc u (); endmodule
