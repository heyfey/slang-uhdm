// a $unit:: call in a module that declares a function of the same name
function automatic int f(int a);
  return a + 1;
endfunction
module dut(input int a, output int z, output int y);
  function automatic int f(int a);
    return a + 2;
  endfunction
  assign z = $unit::f(a);
  assign y = f(a);
endmodule
