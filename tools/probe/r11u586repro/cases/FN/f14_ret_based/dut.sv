module dut (output int y);
  function automatic int f(); int b; b = 8'd2; return b; endfunction
  localparam int P = f();
  assign y = P;
endmodule
