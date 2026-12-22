// pass 797: a program function written with an empty port list holds a typedef
program pr;
  function int g();
    typedef bit [3:0] m_t;
    m_t v;
    v = 4'd3;
    return v;
  endfunction
endprogram
module top; endmodule
