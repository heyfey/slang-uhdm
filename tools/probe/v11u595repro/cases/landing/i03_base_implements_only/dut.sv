package p;
  interface class A; pure virtual function int get(); endclass
  class base implements A;
    virtual function int get(); return 1; endfunction
  endclass
  class k extends base;
  endclass
endpackage
module top; p::k o; endmodule
