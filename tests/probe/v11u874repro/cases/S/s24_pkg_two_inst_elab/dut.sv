package pk;
  class c;
    extern function int f(int a);
  endclass
endpackage
module m;
  pk::c o;
endmodule
module top;
  m u1();
  m u2();
endmodule
