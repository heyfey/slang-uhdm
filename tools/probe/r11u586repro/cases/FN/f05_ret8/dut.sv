module dut (output int y);
  function automatic logic [7:0] f(); int b; b = 2; return b; endfunction
  localparam int P = f();
  assign y = P;
endmodule
