package params;
   parameter P = 7;
endpackage

module c ();
   logic [params::P : 0] val1;
endmodule

module top ();
   c u ();
endmodule
