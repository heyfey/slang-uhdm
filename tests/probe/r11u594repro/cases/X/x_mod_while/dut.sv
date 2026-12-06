module top;
bit gate;
function automatic void f(int a);
  while (a > 0) gate = 0;
endfunction
endmodule
