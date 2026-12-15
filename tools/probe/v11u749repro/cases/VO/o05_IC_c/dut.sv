module top ();
  interface class IC;
    typedef int T;
  endclass
  class c;
    function void f(IC::T a);
    endfunction
  endclass
endmodule
