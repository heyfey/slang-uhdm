package p;
  class c;
    typedef string m_t;
    function void f();
      m_t s;
      s = "a";
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
