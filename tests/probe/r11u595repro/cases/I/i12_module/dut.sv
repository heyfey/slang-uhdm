module top;
  interface class I;
    pure virtual function void f();
  endclass
  class C implements I;
    virtual function void f(); endfunction
  endclass
  C h;
endmodule
