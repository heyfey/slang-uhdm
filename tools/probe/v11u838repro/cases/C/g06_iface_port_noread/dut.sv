interface ifc(input enum logic [1:0] {A, B} p);
endinterface
module top;
  ifc i(.p());
endmodule
