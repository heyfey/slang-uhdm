interface ifc;
  logic v;
endinterface

module sub(ifc p);
endmodule

module top;
  ifc arr [2] ();
  localparam [3:0] K = 4'd1;
  sub u(.p(arr[K]));
endmodule
