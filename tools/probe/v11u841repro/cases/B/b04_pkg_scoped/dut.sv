package pk;
  parameter I = 1;
endpackage
interface ifc;
  logic v;
  modport mp(input v);
endinterface
module sub(ifc p);
endmodule
module top;
  ifc arr [3] ();
  sub u(.p(arr[pk::I]));
endmodule
