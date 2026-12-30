class C;
  rand int x;
  constraint c { x < $my_f(3); }
endclass
module top;
  C c;
endmodule
