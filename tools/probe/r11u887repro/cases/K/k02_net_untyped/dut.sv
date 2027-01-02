package params;
   parameter P = 7;
endpackage

module top ();
   logic [params::P : 0] val1;
endmodule
