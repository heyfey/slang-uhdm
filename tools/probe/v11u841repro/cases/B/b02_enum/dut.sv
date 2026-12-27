interface ifc;
  logic v;
  modport mp(input v);
endinterface
module sub(ifc p);
endmodule
module top;
  ifc arr [3] ();
  typedef enum {E0, E1} e_t;
  sub u(.p(arr[E1]));
endmodule
