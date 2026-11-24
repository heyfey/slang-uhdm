// interface port without modport, 3-D unpacked member
interface ifc; logic [1:0] d [2][2][2]; logic [1:0] y; endinterface
module rd(ifc p);
  always_comb begin
    p.y = '0;
    for (int w = 0; w < 2; w++) for (int k = 0; k < 2; k++) p.y = p.y | p.d[w][k][1];
  end
endmodule
module top(input logic [1:0] a, output logic [1:0] y);
  ifc i(); rd r(.p(i));
  for (genvar g = 0; g < 2; g++) begin : gg
    assign i.d[g][0][0] = a; assign i.d[g][0][1] = a; assign i.d[g][1][0] = ~a; assign i.d[g][1][1] = a;
  end
  assign y = i.y;
endmodule
