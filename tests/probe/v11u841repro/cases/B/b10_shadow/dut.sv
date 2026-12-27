interface ifc;
  logic v;
  modport mp(input v);
endinterface
module sub(ifc p);
endmodule
module top;
  ifc arr [3] ();
  localparam K = 1;
  if (1) begin : g
    localparam K = 2;
    sub u(.p(arr[K]));
  end
endmodule
