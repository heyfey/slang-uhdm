module dut(output [31:0] y);
  function automatic int f(int x); if (x) return 1; return 2; endfunction
  localparam shortint P = f(0);
endmodule
