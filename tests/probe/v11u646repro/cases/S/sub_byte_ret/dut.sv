module dut(output [31:0] y);
  function automatic byte f(); byte a, b; a = 6; b = 2; a -= b; return a; endfunction
  localparam int P = f();
endmodule
