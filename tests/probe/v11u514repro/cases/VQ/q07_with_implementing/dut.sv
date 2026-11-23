module top;
  interface class A #(type T = int);
    pure virtual function T get();
  endclass
  class C implements A#(int);
    virtual function int get(); return 1; endfunction
  endclass
endmodule
