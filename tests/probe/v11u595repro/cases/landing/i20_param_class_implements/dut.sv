package p;
  interface class A #(type T = int); pure virtual function T get(); endclass
  class k #(type U = int) implements A #(U);
    virtual function U get(); U v; return v; endfunction
  endclass
endpackage
module top; p::k #(byte) o; p::k o2; endmodule
