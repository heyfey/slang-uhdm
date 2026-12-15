module top ();
  interface class ic;
    typedef int T;
  endclass
  module inner ();
    class C;
      function void f(ic::T a);
      endfunction
    endclass
  endmodule
  inner i0 ();
endmodule
