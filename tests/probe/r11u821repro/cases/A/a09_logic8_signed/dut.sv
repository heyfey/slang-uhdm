module dut(output [31:0] y);
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam logic signed [7:0] P = f();
endmodule
