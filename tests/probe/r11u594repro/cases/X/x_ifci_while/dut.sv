interface ifc;
bit gate;
function automatic void f(int a);
  while (a > 0) gate = 0;
endfunction
endinterface
module top; ifc u(); endmodule
