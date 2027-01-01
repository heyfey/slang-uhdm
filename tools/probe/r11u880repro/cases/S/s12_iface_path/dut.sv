interface if1;
   integer var1;
endinterface
interface if2;
   if1 i1 ();
   integer var2;
endinterface
module m;
   if2 i2a ();
   assign i2a.i1.var1 = 1;
endmodule
