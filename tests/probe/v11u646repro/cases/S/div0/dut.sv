module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; a /= 0; return a; endfunction
  localparam int P = f();
endmodule
