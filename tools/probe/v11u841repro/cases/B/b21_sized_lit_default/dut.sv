interface ifc;
  logic v;
  modport mp(input v);
endinterface
module sub(ifc p);
endmodule
module top;
  ifc arr [3] ();
  localparam K = 32'd1;
  sub u(.p(arr[K]));
endmodule
