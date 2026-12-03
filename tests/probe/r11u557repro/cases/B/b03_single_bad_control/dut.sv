// § subBodyListUnwrap557 control: ONE bad item (bindItems returns it alone,
// unchanged since v12.1)
package p;
  class obj; endclass
  class pc #(type T = obj);
    function void f(T o);
      o.missing();
    endfunction
  endclass
endpackage
module top;
endmodule
