interface ifc;
bit gate;
function automatic void f(int a);
  for (int i = 0; gate; i++) if (a > 0) gate = 0;
endfunction
endinterface
module top; ifc u(); endmodule
