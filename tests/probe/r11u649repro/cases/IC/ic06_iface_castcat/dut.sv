package pk;
   parameter logic [2:0] P = 3'({3'h1});
endpackage
interface ifc;
   import pk::*;
   logic [2:0] s;
endinterface
module top(output int o);
   ifc u();
   assign o = 0;
endmodule
