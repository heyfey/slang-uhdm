module dut_top #(parameter P = 2) (input b, output o);
  function automatic int fc(input int x); return x + 1; endfunction
  int rv = fc(2);
  sz u1 (.d(rv), .q(o));
endmodule
module sz(input [7:0] d, output q);
endmodule
