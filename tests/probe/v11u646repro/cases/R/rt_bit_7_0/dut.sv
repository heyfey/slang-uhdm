module dut(output [31:0] y);
  function automatic bit [7:0] f(); bit [7:0] a, b; a = 1; b = 2; return b; endfunction
  localparam int P = f();
endmodule
