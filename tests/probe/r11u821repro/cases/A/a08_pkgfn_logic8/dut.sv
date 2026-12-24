package p;
  function automatic int f(); int b; b = 2; return b; endfunction
endpackage
module dut(output [31:0] y);
  localparam logic [7:0] P = p::f();
endmodule
