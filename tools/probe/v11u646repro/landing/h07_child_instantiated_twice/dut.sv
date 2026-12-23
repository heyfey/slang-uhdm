module child(output [31:0] y);
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
  localparam int P = f();
  assign y = P;
endmodule
module dut(output [31:0] y, output [31:0] z);
  child c0 (.y(y));
  child c1 (.y(z));
endmodule
