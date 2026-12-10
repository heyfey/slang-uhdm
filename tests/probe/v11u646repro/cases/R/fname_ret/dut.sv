module dut(output [31:0] y);
  function automatic int f(); int a; a = 1; f = 2; endfunction
  localparam shortint P = f();
endmodule
