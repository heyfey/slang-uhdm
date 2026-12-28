module test(p);
   output p;
   assign q = 1;
   assign p = q;
endmodule
module main;
   wire sig;
   test inst(sig);
endmodule
