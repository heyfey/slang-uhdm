module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
  localparam int P = f();
  logic [P + 1:0] z;
  assign y = z;
endmodule
