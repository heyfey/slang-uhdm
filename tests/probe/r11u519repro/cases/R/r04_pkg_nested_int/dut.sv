package my_pkg;
   function automatic int g();
      return 7;
   endfunction
   function automatic int f();
      return g();
   endfunction
endpackage
module dut(output int o);
   assign o = my_pkg::f();
endmodule
