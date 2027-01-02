package params;
   parameter P = 7;
endpackage

module c (val1);
   input logic [params::P : 0] val1;
endmodule

module top ();
   c u (.val1('0));
endmodule
