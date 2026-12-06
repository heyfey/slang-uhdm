package p;
class c #(type T = int);
  static bit gate;
  function void f(T a);
    if (gate) if (a > 0) gate = 0;
  endfunction
endclass
endpackage
module top; endmodule
