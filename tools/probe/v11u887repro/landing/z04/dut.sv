// landing 887 z04: constant expressions on the right side of continuous assignments and in selects
module dut #(parameter A = 3, parameter B = 5) (input [15:0] v, output o0, output [7:0] o1, output [7:0] o2,
                                               output [3:0] o3, output o4, output o5, output [7:0] o6);
  wire q;
  assign q = 1;
  assign o0 = q;
  assign o1 = A + B;
  assign o2 = (A > B) ? 8'd1 : 8'd2;
  assign o3 = {2{2'b10}};
  assign o4 = v[B - A];
  assign o5 = v[-(-A)];
  assign o6 = v[A +: 8] & {8{1'b1}};
  wire [7:0] n0 = A * B;
  wire [7:0] n1 = ~8'd0;
endmodule
