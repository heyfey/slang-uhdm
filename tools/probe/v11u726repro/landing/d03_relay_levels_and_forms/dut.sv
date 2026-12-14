package rp;
  localparam bit [1:0][2:0][2:0] TA = { {3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000} };
  localparam bit [1:0][2:0][2:0] TB = { {3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111} };
endpackage
module leaf import rp::*; #(parameter bit [1:0][2:0][2:0] mat_p = TA, parameter bit [2:0][2:0] row_p = 9'd0, parameter any_p = 0)
  (output logic [2:0][2:0] row1, output logic [8:0] r, output logic [17:0] a);
  for (genvar i = 0; i < 3; i++) begin : g
    assign row1[i] = mat_p[1][i];
  end
  assign r = row_p;
  assign a = any_p;
endmodule
module mid2 import rp::*; #(parameter bit [1:0][2:0][2:0] mat_p = TA)
  (output logic [2:0][2:0] x [5], output logic [8:0] r [5], output logic [17:0] a [5]);
  leaf #(.mat_p(mat_p)) byname (.row1(x[0]), .r(r[0]), .a(a[0]));
  leaf #(mat_p) bypos (.row1(x[1]), .r(r[1]), .a(a[1]));
  leaf #(.mat_p(mat_p), .row_p(mat_p[1]), .any_p(mat_p)) sel (.row1(x[2]), .r(r[2]), .a(a[2]));
  leaf #(.mat_p(mat_p ^ 18'h3)) expr (.row1(x[3]), .r(r[3]), .a(a[3]));
  if (1) begin : gb
    leaf #(.mat_p(mat_p)) ingen (.row1(x[4]), .r(r[4]), .a(a[4]));
  end
endmodule
module mid1 import rp::*; #(parameter bit [1:0][2:0][2:0] mat_p = TB)
  (output logic [2:0][2:0] x [5], output logic [8:0] r [5], output logic [17:0] a [5]);
  mid2 #(.mat_p(mat_p)) m (.x(x), .r(r), .a(a));
endmodule
module top import rp::*; (output logic [2:0][2:0] x0 [5], x1 [5], x2 [5], x3 [5], output logic [8:0] r0 [5], r1 [5], r2 [5], r3 [5],
                          output logic [17:0] a0 [5], a1 [5], a2 [5], a3 [5]);
  mid1 d (.x(x0), .r(r0), .a(a0));
  mid1 #(.mat_p(TA)) o1 (.x(x1), .r(r1), .a(a1));
  mid1 #(.mat_p({ {3'd1, 3'd2, 3'd3}, {3'd4, 3'd5, 3'd6} })) o2 (.x(x2), .r(r2), .a(a2));
  mid1 #(.mat_p(18'h2A5A5)) o3 (.x(x3), .r(r3), .a(a3));
endmodule
