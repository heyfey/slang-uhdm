module dut(output [31:0] y);
  function automatic int f(int x); return x - 2; endfunction
  localparam int P = f(6);
  assign y = P + 1;
endmodule
