package params;
   parameter int P = 7;
endpackage

module top (val1);
   input logic [params::P : 0] val1;
endmodule
