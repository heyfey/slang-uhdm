package sp;
  interface class ic #(type X = int);
    typedef X T;
  endclass
  class C implements ic#(int);
    function ic#(int)::T g(ic#(int)::T a);
      return a;
    endfunction
  endclass
endpackage
module top;
endmodule
