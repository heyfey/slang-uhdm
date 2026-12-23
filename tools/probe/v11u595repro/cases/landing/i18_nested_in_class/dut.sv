package p;
  class outer;
    interface class A; pure virtual function int get(); endclass
    class k implements A;
      virtual function int get(); return 1; endfunction
    endclass
    k o;
  endclass
endpackage
module top; p::outer o; endmodule
