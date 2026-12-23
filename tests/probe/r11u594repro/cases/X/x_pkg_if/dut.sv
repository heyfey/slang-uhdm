package p;
bit gate;
function automatic void f(int a);
  if (gate) if (a > 0) gate = 0;
endfunction
endpackage
module top; endmodule
