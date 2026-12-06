bit gate;
function automatic void f(int a, bit [7:0] v);
  if (v[a +: 2] == 0) gate = 0;
endfunction
module top; endmodule
