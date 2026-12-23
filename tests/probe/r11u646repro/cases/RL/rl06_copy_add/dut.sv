module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 1; b = 2; b += 0; return b; endfunction
  localparam int P = f();
endmodule
