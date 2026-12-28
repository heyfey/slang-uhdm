package pk;
  typedef logic t_t;
endpackage
interface ifc;
  wire pk::t_t dv = 1'b1;
endinterface
module top;
  ifc u ();
endmodule
