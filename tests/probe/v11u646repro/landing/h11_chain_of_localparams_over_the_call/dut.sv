module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
  localparam int P = f();
  localparam int Q = P + 1;
  localparam int R = Q + 1;
  assign y = R;
endmodule
