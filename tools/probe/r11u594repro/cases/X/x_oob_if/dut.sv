class c;
  static bit gate;
  extern function void f(int a);
endclass
function void c::f(int a);
  if (gate) if (a > 0) gate = 0;
endfunction
module top; endmodule
