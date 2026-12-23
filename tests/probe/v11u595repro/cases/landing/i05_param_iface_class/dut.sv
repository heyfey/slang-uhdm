package p;
  interface class A #(type T = int);
    pure virtual function T get();
  endclass
  class k implements A #(byte);
    virtual function byte get(); return 0; endfunction
  endclass
  class k2 implements A;
    virtual function int get(); return 0; endfunction
  endclass
endpackage
module top; p::k o; p::k2 o2; endmodule
