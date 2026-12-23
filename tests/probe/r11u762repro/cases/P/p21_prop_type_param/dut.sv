package p;
  class c #(type T=int);
    T m_val;
    function new(); m_val = 0; endfunction
  endclass
endpackage
module top;
  p::c#(int) h; initial h = new;
endmodule
