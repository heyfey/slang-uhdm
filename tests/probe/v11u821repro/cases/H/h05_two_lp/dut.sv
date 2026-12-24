module dut(output [31:0] y);
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam logic [7:0] P = f();
  localparam logic [3:0] Q = f();
endmodule
