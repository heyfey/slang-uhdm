package p;
  interface class I;
    pure virtual function void f();
  endclass
  class C implements I;
    virtual function void f(); endfunction
  endclass
endpackage
module top;
  p::C h;
endmodule
