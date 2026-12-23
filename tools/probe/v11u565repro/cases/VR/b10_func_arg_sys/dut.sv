// a $unit:: parameter as an argument of a system function and of a function
parameter int K = 6;
module dut(input int a, output int z, output int y);
  function automatic int g(int x); return x + 1; endfunction
  assign z = $clog2($unit::K);
  assign y = g($unit::K);
endmodule
