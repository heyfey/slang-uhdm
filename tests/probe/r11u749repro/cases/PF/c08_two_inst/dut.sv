module sub ();
  interface class ic;
    typedef int int_t;
    pure virtual function void f(int_t v);
  endclass
endmodule
module top ();
  sub u1 ();
  sub u2 ();
  sub u3 ();
endmodule
