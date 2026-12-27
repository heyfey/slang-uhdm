interface ifc;
  logic v;
endinterface

module sub(ifc p);
endmodule

module top;
  ifc arr [2] ();
  localparam int K = 1;
  if (K > 0) begin : g
    sub u(.p(arr[K]));
  end
endmodule
