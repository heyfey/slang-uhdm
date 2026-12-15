module top ();
  interface class I #(type X = int);
    typedef int T;
    pure virtual function void f(T a);
  endclass
  class C implements I#(bit);
    virtual function void f(int a);
    endfunction
  endclass
  C c;
endmodule
