interface ifc;
bit gate;
function void sink(int x); endfunction
function automatic void f(int a, bit [7:0] v);
  if (gate) sink(v[a]);
endfunction
endinterface
module top; endmodule
