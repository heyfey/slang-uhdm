package b;
  localparam int C = 5;
  function int f();
    f = C;
  endfunction
endpackage
module dut (output int o);
  assign o = b::f();
endmodule
