module dut(output [31:0] y);
  localparam int P = f();
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
endmodule
