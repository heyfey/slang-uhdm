package p;
  interface class A; pure virtual function int get(); endclass
  class base; int x; endclass
  class k extends base implements A;
    virtual function int get(); return x; endfunction
  endclass
endpackage
module top; p::k o; endmodule
