module dut(output [31:0] y);
  function automatic logic [15:0] f(); logic [15:0] a, b; a = 1; b = 2; return b; endfunction
  localparam int P = f();
endmodule
