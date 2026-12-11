interface ifc; logic [3:0] arr [2]; logic o; modport m(input arr, output o); endinterface
module leaf(ifc.m p);
  assign p.o = ^p.arr[0];
endmodule
module top(output logic o);
  ifc i();
  leaf d(.p(i.m));
  assign o = i.o;
endmodule
