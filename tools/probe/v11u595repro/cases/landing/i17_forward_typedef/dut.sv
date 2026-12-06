package p;
  typedef interface class A;
  class holder; A h; endclass
  interface class A; pure virtual function int get(); endclass
endpackage
module top; p::holder o; endmodule
