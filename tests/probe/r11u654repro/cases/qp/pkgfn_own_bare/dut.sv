package test1;
  localparam int MY_CONST = 5;
  function int f(); f = MY_CONST; endfunction
endpackage
module dut(output int a);
  assign a = 1;
endmodule
