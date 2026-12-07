class C; int x; endclass
typedef C c_t;
module child #(parameter type T = c_t) ();
  T h;
endmodule
module top;
  child c ();
endmodule
