module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
  localparam int unsigned P = f();
  assign y = P + 1;
endmodule
