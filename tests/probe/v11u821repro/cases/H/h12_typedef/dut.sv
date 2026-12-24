module dut(output [31:0] y);
  typedef logic [7:0] byte_t;
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam byte_t P = f();
endmodule
