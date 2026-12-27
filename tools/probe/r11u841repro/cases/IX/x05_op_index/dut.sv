interface ifc;
  logic v;
endinterface

module sub(ifc p);
endmodule

module top;
  ifc arr [2] ();
  localparam int K = 1;
  sub u(.p(arr[K - 1]));
endmodule
