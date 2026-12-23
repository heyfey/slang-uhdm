package my_pkg;
   function automatic logic [3:0] g();
      return 4'd5;
   endfunction
   function automatic logic [7:0] f();
      return g();
   endfunction
endpackage
module dut(output logic [7:0] o);
   assign o = my_pkg::f();
endmodule
