module dut(output [31:0] y);
  function automatic int f(); int a; a = 6; for (int i = 0; i < 2; i++) a -= 1; return a; endfunction
  localparam int P = f();
endmodule
