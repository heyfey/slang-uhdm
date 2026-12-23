interface ifc; logic [3:0] arr [2]; endinterface
module top(input logic [7:0] x, output logic [7:0] o);
  ifc i();
  assign i.arr[0] = x[3:0];
  assign i.arr[1] = x[7:4];
  for (genvar g = 0; g < 2; g++) begin : g_in
    assign o[g*4 +: 4] = i.arr[g];
  end
endmodule
