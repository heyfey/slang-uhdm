class C;
  int n;
  extern function new(int a);
endclass
function C::new(int a);
  int b;
  b = a;
  if (b != 0) b--;
  n = b;
endfunction
module top;
  initial begin C c = new(3); end
endmodule
