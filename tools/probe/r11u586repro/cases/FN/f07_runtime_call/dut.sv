module dut (output int y);
  function automatic int f(); int b; b = 2; return b; endfunction
  assign y = f();
endmodule
