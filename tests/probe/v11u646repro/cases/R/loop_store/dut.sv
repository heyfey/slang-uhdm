module dut(output [31:0] y);
  function automatic int f(); int b; for (int i = 0; i < 1; i++) b = 2; return b; endfunction
  localparam shortint P = f();
endmodule
