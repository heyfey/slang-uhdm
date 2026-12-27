interface ifc;
  logic v;
  modport mp(input v);
endinterface

module sub(ifc.mp p);
endmodule

module top;
  ifc arr [2] ();
  localparam int K = 1;
  sub u(.p(arr[K]));
endmodule
