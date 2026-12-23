class C;
  extern function int f(int a);
endclass
function int C::f(int a);
  int b;
  b = a;
  case (b)
    1: b++;
    default: b--;
  endcase
  return b;
endfunction
module top;
  initial begin C c = new; C d = new; void'(c.f(2)); void'(d.f(1)); end
endmodule
