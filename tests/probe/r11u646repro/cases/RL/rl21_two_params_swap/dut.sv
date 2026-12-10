module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
  localparam logic [7:0] Q = f();
  localparam int P = f();
endmodule
