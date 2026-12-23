package p;
  interface class A;
    pure virtual function int get();
  endclass : A
  class k implements A;
    virtual function int get(); return 1; endfunction : get
  endclass : k
endpackage : p
module top; p::k o; endmodule
