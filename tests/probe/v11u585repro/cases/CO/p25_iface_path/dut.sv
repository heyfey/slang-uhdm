interface ifc; logic [3:0] s; endinterface
module top(input logic [3:0] z, output logic [7:0] q);
  ifc i0();
  assign i0.s = z;
  for (genvar j = 0; j < 2; j++) begin : g
    assign q[j*4 +: 4] = 4'(i0.s);
  end
endmodule
