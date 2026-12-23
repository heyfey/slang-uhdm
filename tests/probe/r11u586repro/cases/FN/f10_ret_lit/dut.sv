module dut (output int y);
  function automatic int f(); return 2; endfunction
  localparam int P = f();
  assign y = P;
endmodule
