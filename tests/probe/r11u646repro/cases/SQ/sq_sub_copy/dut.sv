module dut(output [31:0] y);
  function automatic int f(); int a, b, c; a = 6; b = 2; a -= b; c = a; return c; endfunction
  localparam int P = f();
endmodule
