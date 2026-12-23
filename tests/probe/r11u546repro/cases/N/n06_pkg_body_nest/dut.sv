package p;
  function automatic int m2(int x); return 2 * x; endfunction
  function automatic int m4(int x); return m2(m2(x)); endfunction
endpackage
module dut(output int o);
  assign o = p::m4(1);
endmodule
