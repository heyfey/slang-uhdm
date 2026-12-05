module dut (output int y);
  function automatic int f(); int b; b = 2; return b + 0; endfunction
  localparam int P = f();
  assign y = P;
endmodule
