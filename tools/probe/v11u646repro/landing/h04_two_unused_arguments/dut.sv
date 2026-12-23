module dut(output [31:0] y);
  function automatic int f(int u, int w); int a, b; a = 1; b = 2; return b; endfunction
  localparam int P = f(4, 5);
endmodule
