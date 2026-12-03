// § subBodyListUnwrap557: a class function whose second item does not bind
// against the type parameter's default
package p;
  class obj; endclass
  class pc #(type T = obj);
    function int f(T o);
      int a;
      a = 1;
      a = o.missing();
      return a;
    endfunction
  endclass
endpackage
module top;
endmodule
