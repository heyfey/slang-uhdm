module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
  function automatic int g(); int a, b; a = 1; b = 5; return b; endfunction
  localparam int P = f();
  localparam shortint Q = g();
endmodule
