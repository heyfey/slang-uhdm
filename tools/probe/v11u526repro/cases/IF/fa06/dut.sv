// an element of an interface-array port, then a 2-D member select
interface ifc; logic [3:0] d [2][2]; logic [3:0] y; endinterface
module rd(ifc p [2]);
  always_comb begin
    p[0].y = '0; p[1].y = '0;
    for (int w = 0; w < 2; w++) for (int k = 0; k < 2; k++) p[0].y = p[0].y ^ p[1].d[w][k];
  end
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  ifc i [2] (); rd r(.p(i));
  assign i[1].d[0][0] = a; assign i[1].d[0][1] = a; assign i[1].d[1][0] = ~a; assign i[1].d[1][1] = a;
  assign y = i[0].y;
endmodule
