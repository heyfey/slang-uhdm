module sink (input int a, output int o);
  assign o = a;
endmodule
module dut (input int x, output int y);
  function automatic int bump(int a, int k = 9);
    return a + k;
  endfunction
  sink u (.a(bump(x)), .o(y));
endmodule
