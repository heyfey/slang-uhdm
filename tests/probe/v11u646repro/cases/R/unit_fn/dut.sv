function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
module dut(output [31:0] y);
  localparam shortint P = f();
endmodule
