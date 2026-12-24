module dut(output [31:0] y);
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam int P = f();
endmodule
