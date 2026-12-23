package my_const;
  localparam int MY_CONST = 5;
endpackage
package test1;
  import my_const::*;
  function int f(); f = MY_CONST; endfunction
endpackage
module dut(output int a);
  assign a = 1;
endmodule
