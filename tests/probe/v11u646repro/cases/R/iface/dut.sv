interface ifc;
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
  localparam shortint P = f();
endinterface
module dut(output [31:0] y);
  ifc i();
endmodule
