interface ifc;
  logic v;
  modport mp(input v);
endinterface
module sub(ifc p);
endmodule
module top;
  ifc arr [3] ();
  localparam int K = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    sub u(arr[K]);
  end
endmodule
