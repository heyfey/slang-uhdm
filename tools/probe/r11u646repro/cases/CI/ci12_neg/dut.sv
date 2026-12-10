// residue of § callIntParamRead646 (tools/probe/r11u646repro/README.md)
module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 2; b = 6; return a - b; endfunction
  localparam int P = f();
  assign y = P + 1;
endmodule
