interface ifc; logic [3:0] arr [2]; logic [3:0] w; endinterface
module top(input logic s, output logic [3:0] a);
  ifc i();
  always_comb a = i.arr[s];
endmodule
