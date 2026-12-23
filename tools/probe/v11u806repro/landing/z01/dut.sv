module sub(input logic [7:0] a, input logic [3:0] b,
           output logic [7:0] o1, o2, o3, output logic [1:0][3:0] o4);
  assign o1 = '{7: a[0], 3: b[1], default: a[7]};
  assign o2 = '{default: 1'b0, 0: a[1] & b[0]};
  assign o3 = '{0: 1'b1, 1: 1'b0, default: 1'b1};
  assign o4 = '{1: b, default: a[3:0]};
endmodule
module y01(input logic [7:0] a, input logic [3:0] b,
           output logic [7:0] p1, p2, p3, q1, q2, q3,
           output logic [1:0][3:0] p4, q4, output logic [7:0] r);
  sub u0(a, b, p1, p2, p3, p4);
  sub u1(~a, b, q1, q2, q3, q4);
  wire [7:0] w = '{default: a[0]};
  assign r = '{6: w[1], 5: a[2] ? b[0] : b[1], default: ~a[0]};
endmodule
