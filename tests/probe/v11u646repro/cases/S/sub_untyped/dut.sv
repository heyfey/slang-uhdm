module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; a -= b; return a; endfunction
  localparam P = f();
endmodule
