package my_const;
  localparam int MY_CONST = 5;
endpackage
package test1;
  function int f(); f = my_const::MY_CONST + 1; endfunction
endpackage
module dut(output int a);
  assign a = 1;
endmodule
