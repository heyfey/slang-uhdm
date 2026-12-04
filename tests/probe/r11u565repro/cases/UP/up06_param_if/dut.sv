// a $unit:: parameter in an if condition and a function return
localparam int K = 3;
module dut(input int a, output int z);
  function automatic int g(int x);
    return x + $unit::K;
  endfunction
  always_comb
    if (a > $unit::K) z = g(a);
    else z = 0;
endmodule
