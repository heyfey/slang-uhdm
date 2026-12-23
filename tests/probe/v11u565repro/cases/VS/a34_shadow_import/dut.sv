// a $unit:: call in a module that wildcard-imports a package function of the same name
package p;
  function automatic int f(int a);
    return a + 2;
  endfunction
endpackage
function automatic int f(int a);
  return a + 1;
endfunction
module dut import p::*; (input int a, output int z);
  assign z = $unit::f(a);
endmodule
