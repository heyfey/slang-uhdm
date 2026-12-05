module dut (output int y);
  function automatic int f(); int b; b = 2; f = b; endfunction
  localparam int P = f();
  assign y = P;
endmodule
