package pk;
  interface class A;
  endclass
endpackage
interface class B;
endclass
interface class Top extends pk::A, B;
endclass
module top;
endmodule
