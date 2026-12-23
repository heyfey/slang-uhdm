package a;
  localparam int C = 5;
endpackage
module dut (output int o);
  function int f();
    f = a::C;
  endfunction
  assign o = 0;
endmodule
