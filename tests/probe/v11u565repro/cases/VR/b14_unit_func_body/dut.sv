// a $unit:: parameter read inside a $unit function body
parameter int K = 6;
function automatic int f(int x);
  return x + $unit::K;
endfunction
module dut(input int a, output int z);
  assign z = f(a);
endmodule
