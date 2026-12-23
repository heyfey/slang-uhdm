// a $unit:: call in a parameter declared before a module function that calls it
function automatic int f(int a);
  return a + 1;
endfunction
module dut(input int a, output int z);
  parameter int P = $unit::f(3);
  function automatic int g(int x);
    return $unit::f(x) + P;
  endfunction
  assign z = g(a);
endmodule
