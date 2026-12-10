module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 1; begin b = 2; end return b; endfunction
  localparam int P = f();
endmodule
