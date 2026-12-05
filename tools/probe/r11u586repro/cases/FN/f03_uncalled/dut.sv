module dut (output int y);
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam int P = 5;
  assign y = P;
endmodule
