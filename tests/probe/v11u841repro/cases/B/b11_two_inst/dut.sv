interface ifc;
  logic v;
  modport mp(input v);
endinterface
module sub(ifc p);
endmodule
module top;
  ifc arr [3] ();
  localparam K = 1;
  sub u(.p(arr[K]));
  sub v(.p(arr[K]));
endmodule
