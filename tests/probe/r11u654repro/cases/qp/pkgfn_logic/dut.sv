package my_const;
  localparam logic [7:0] MY_CONST = 8'h5;
endpackage
package test1;
  function int f(); f = my_const::MY_CONST; endfunction
endpackage
module dut(output int a);
  assign a = 1;
endmodule
