interface ifc;
  logic v;
  modport mp(input v);
endinterface
module sub(ifc p);
endmodule
module mid #(parameter K = 1);
  ifc arr [3] ();
  sub u(.p(arr[K]));
endmodule
module top;
  mid m();
endmodule
