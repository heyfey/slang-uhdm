int label;
module top(output int o);
  function automatic int f(int a); return a + label; endfunction
  task automatic t(output int r); r = label; endtask
  initial begin int x; t(x); o = f(x); end
endmodule
