module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 1; f = 2; endfunction
  localparam int P = f();
endmodule
