module dut(output [31:0] y);
  function automatic int f(int u); int a, b; a = 1; b = 2; case (u) 0: a = 3; default: a = 4; endcase return b; endfunction
  localparam int P = f(0);
endmodule
