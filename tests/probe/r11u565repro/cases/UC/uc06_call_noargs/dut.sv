// a $unit:: function call with empty parens
function automatic int f();
  return 5;
endfunction
module dut(output int z);
  assign z = $unit::f();
endmodule
