module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
  localparam int P = f();
  function automatic int g(); int a, b; a = 6; b = 2; return a + b; endfunction
  localparam int Q = g();
  assign y = P * 2;
endmodule
