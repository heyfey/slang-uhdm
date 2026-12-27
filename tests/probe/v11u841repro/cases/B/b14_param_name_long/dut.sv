interface ifc;
  logic v;
  modport mp(input v);
endinterface
module sub(ifc p);
endmodule
module top;
  ifc arr [3] ();
  localparam int unsigned_index_2 = 2;
  sub u(.p(arr[unsigned_index_2]));
endmodule
