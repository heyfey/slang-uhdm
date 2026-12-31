class c #(int P = 1);
  extern function int f(int a);
endclass
module top;
  c #(1) a;
  c #(2) b;
endmodule
