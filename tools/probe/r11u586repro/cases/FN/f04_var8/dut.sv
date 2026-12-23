module dut (output int y);
  function automatic int f(); logic [7:0] b; b = 2; return b; endfunction
  localparam int P = f();
  assign y = P;
endmodule
