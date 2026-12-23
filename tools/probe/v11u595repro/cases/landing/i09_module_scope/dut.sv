module top;
  interface class A; pure virtual function int get(); endclass
  class k implements A;
    virtual function int get(); return 1; endfunction
  endclass
  k o;
endmodule
