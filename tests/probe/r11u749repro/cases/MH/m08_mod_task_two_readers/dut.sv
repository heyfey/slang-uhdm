module top ();
  interface class ic;
    typedef int T;
  endclass
  class A;
    task t(ic::T a);
    endtask
  endclass
  class B;
    function void g(ic::T a, ic::T b);
    endfunction
  endclass
endmodule
