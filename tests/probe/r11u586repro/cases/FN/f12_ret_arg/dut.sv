module dut (output int y);
  function automatic int f(int x); int b; b = x; return b; endfunction
  localparam int P = f(2);
  assign y = P;
endmodule
