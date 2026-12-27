interface ifc;
  logic v;
endinterface

module sub(ifc p);
endmodule

module top #(parameter K = 1);
  ifc arr [2] ();
  sub u(.p(arr[K]));
endmodule
