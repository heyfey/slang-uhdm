module dut #(parameter logic [7:0] P = f()) (output [31:0] y);
  function automatic int f(); int b; b = 2; return b; endfunction
endmodule
