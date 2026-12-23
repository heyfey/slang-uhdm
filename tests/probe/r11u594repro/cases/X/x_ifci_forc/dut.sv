interface ifc;
bit gate;
function automatic void f(int a);
  for (int i = 0; a > 0; i++) gate = 0;
endfunction
endinterface
module top; ifc u(); endmodule
