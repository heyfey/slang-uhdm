module top ();
  interface class ic;
    typedef logic [3:0] T;
  endclass
  class C;
    task t(input ic::T a, output ic::T b, inout ic::T c, ref ic::T d);
    endtask
  endclass
endmodule
