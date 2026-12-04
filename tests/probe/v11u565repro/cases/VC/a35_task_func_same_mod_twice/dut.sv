// $unit:: calls of a task and a function from one always block, the function inside the task's argument
function automatic int f(int a);
  return a + 1;
endfunction
task automatic t(input int a, output int b);
  b = a * 3;
endtask
module dut(input int a, output int z);
  always_comb $unit::t($unit::f(a), z);
endmodule
