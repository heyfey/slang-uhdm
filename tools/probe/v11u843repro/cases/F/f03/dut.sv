module stam () ;
   parameter WIDTH_IN = 8;
   parameter ABS = 0;
   parameter M = (!ABS) ? 7 : WIDTH_IN;
   parameter AFTER_DC_WIDTH = M;
endmodule
