package p;
class c #(type T = int);
  static bit gate;
  function void f(T a);
    for (int i = 0; a > 0; i++) gate = 0;
  endfunction
endclass
endpackage
module top; endmodule
