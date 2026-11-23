package b;
   function automatic logic get_1();
      return 1'b1;
   endfunction
endpackage
package my_pkg;
   function automatic logic get_1_by_function();
      return b::get_1();
   endfunction
endpackage
module dut(output logic o);
   assign o = my_pkg::get_1_by_function();
endmodule
