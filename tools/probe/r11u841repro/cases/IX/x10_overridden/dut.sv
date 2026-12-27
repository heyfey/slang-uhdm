interface ifc;
  logic v;
endinterface

module sub(ifc p);
endmodule

module mid #(parameter K = 0);
  ifc arr [2] ();
  sub u(.p(arr[K]));
endmodule

module top;
  mid #(.K(1)) r();
endmodule
