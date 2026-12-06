class c;
  static bit gate;
  extern function void f(int a);
endclass
function void c::f(int a);
  for (int i = 0; gate; i++) if (a > 0) gate = 0;
endfunction
module top; endmodule
