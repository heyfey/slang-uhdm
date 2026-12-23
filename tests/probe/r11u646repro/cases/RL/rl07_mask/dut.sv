module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 1; b = 300; return b; endfunction
  localparam logic [7:0] P = f();
endmodule
