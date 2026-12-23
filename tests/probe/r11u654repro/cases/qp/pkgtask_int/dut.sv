package my_const;
  localparam int MY_CONST = 5;
endpackage
package test1;
  task automatic t(output int o); o = my_const::MY_CONST; endtask
endpackage
module dut(output int a);
  assign a = 1;
endmodule
