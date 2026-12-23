module dut(output [31:0] y);
  function automatic int f(input int x); int a; a = x; a -= 2; return a; endfunction
  localparam int P = f(6);
endmodule
