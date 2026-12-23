module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
  function automatic int g(); int a, b; a = 6; b = 2; a += b; return a; endfunction
  localparam int P = f();
  localparam int Q = g();
  assign y = P + Q;
endmodule
