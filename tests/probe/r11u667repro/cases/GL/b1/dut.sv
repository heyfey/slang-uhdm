interface ifc; logic [3:0] arr [2]; endinterface
module top(input logic [7:0] x, output logic [3:0] o);
  ifc i();
  for (genvar g = 0; g < 2; g++) begin : g_in
    assign i.arr[g] = x[g*4 +: 4];
  end
  assign o = i.arr[0];
endmodule
