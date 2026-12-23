package my_const;
  localparam int MY_CONST = 5;
endpackage
package test1;
  function int f(); f = my_const::MY_CONST; endfunction
endpackage
module dut(output int a);
  assign a = test1::f();
endmodule
