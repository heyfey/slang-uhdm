package my_const;
  localparam int MY_CONST = 5;
endpackage
module dut(output int a);
  assign a = my_const::MY_CONST;
endmodule
