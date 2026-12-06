package sp;
  interface class ic;
    typedef int T;
  endclass
  class C;
    task t(input ic::T a, output ic::T b);
      b = a;
    endtask
  endclass
endpackage
module top;
endmodule
