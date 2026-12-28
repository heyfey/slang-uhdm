package pk;
  typedef logic [3:0] t_t;
endpackage
interface ifc;
  wire pk::t_t dv = 4'h3;
endinterface
module top;
  ifc u ();
endmodule
