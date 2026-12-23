module dut (output int y);
  function automatic int f(); int b; b = 2; b = 3; return b; endfunction
  localparam int P = f();
  assign y = P;
endmodule
