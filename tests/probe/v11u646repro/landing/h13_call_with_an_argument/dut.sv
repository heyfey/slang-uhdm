module dut(output [31:0] y);
  function automatic int f(int k); int a, b; a = 1; b = 2; return b; endfunction
  localparam int P = f(3);
endmodule
