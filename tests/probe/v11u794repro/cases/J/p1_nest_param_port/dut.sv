interface inner_if #(parameter int IW = 5);
  logic [IW-1:0] id;
endinterface
interface tif #(parameter int A = 7);
  logic d;
  inner_if #(.IW(A)) nest();
endinterface
module leaf(tif q0);
  logic z;
  assign z = q0.d;
endmodule
module top;
  tif u();
  leaf a0(.q0(u));
endmodule
