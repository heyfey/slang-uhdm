module dut (output int y);
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam P = f();
  assign y = P;
endmodule
