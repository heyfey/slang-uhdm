// $unit function, task, function in source order
function automatic int f1(int a); return a + 1; endfunction
task t1(output int o); o = 2; endtask
function automatic int f2(int a); return a * 2; endfunction
module top;
  int x, y;
  initial begin x = f1(1); t1(y); x = f2(x); end
endmodule
