// a $unit:: call in a parameter override of an instance
function automatic int f(int a);
  return a + 1;
endfunction
module c #(parameter int P = 1)(input int a, output int z);
  assign z = $unit::f(a) + P;
endmodule
module dut(input int a, output int z);
  c #(.P($unit::f(4))) u(.a(a), .z(z));
endmodule
