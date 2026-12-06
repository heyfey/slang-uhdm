package p;
class c #(type T = int);
  static bit gate;
  function void f(T a);
    for (int i = 0; gate; i++) if (a > 0) gate = 0;
  endfunction
endclass
endpackage
module top; endmodule
