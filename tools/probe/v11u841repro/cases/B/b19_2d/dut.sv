interface ifc;
  logic v;
  modport mp(input v);
endinterface
module sub(ifc p);
endmodule
module top;
  ifc arr [2][2] ();
  localparam K = 1;
  sub u(.p(arr[K][0]));
endmodule
