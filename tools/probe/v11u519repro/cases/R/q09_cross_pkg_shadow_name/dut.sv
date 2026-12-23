package b;
   function automatic logic [3:0] get_1();
      return 4'd1;
   endfunction
endpackage
package my_pkg;
   function automatic logic get_1();
      return 1'b1;
   endfunction
   function automatic logic [3:0] get_1_by_function();
      return b::get_1();
   endfunction
endpackage
module dut(output logic [3:0] o, output logic p);
   assign o = my_pkg::get_1_by_function();
   assign p = my_pkg::get_1();
endmodule
