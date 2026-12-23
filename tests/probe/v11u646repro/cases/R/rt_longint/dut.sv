module dut(output [31:0] y);
  function automatic longint f(); longint a, b; a = 1; b = 2; return b; endfunction
  localparam int P = f();
endmodule
