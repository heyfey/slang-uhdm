package my_const;
  localparam int MY_CONST = 5;
endpackage
module dut(output int a);
  function int f(); f = my_const::MY_CONST; endfunction
  assign a = 1;
endmodule
