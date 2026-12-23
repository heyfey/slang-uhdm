module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 1; b = 70000; return b; endfunction
  localparam shortint P = f();
endmodule
