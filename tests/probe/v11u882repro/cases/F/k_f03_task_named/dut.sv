module dut_top #(parameter P = 2) (input b, output o);
  int rv = 3;
  int r2;
  function automatic int f(input int d); return d; endfunction
  initial r2 = f(.d(rv));
  sz u1 (.d(rv), .q(o));
endmodule
module sz(input [7:0] d, output q);
endmodule
