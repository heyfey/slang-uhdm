package b;
   function automatic logic get_1();
      return 1'b1;
   endfunction
endpackage
package my_pkg;
   import b::*;
   function automatic logic get_1_by_function();
      return get_1();
   endfunction
endpackage
module dut(output logic o);
   assign o = my_pkg::get_1_by_function();
endmodule
