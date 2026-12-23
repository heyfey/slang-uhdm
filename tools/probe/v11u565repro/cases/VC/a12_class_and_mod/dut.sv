// a $unit:: call in a class method and in a module (law abstains)
function automatic int f(int a);
  return a + 1;
endfunction
class C;
  function int m(int x);
    return $unit::f(x);
  endfunction
endclass
module dut(input int a, output int z);
  assign z = $unit::f(a);
endmodule
