module dut (output int y);
  function automatic int f(); int a, b; a = 1; b = 2; a += b; return b; endfunction
  localparam int P = f();
  assign y = P;
endmodule
