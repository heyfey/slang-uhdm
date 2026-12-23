package p;
  parameter logic [3:0][15:0] PT = {16'd4, 16'd3, 16'd2, 16'd1};
  typedef logic [7:0] b_t;
endpackage
module sub #(parameter logic [2:0][31:0] P = {32'd3, 32'd1, 32'd2},
             parameter bit [2:0][7:0] PB = {8'd3, 8'd1, 8'd2},
             parameter logic signed [2:0][7:0] PS = {-8'sd3, 8'sd1, 8'sd2},
             parameter p::b_t [2:0] PA = {8'd9, 8'd8, 8'd7},
             parameter int PI [3] = '{5, 6, 7},
             parameter logic [1:0][1:0][7:0] P3 = {8'd1, 8'd2, 8'd3, 8'd4})
            (input logic [7:0] i, output logic [2:0][31:0] o);
  localparam int unsigned ML = P[1];
  for (genvar d = 0; d < 3; d++) begin : g
    localparam int unsigned X = P[d];
    localparam int XI = P[d];
    localparam int unsigned XB = PB[d];
    localparam int XS = PS[d];
    localparam int unsigned XA = PA[d];
    localparam int XU = PI[d];
    localparam int unsigned XP = p::PT[d];
    localparam int unsigned X3 = P3[d % 2][0];
    localparam int unsigned XE = P[d] + 1;
    localparam int unsigned XR = P[d][7:0];
    localparam logic [15:0] XL = P[d][15:0];
    localparam int unsigned XC = P[2 - d];
    localparam XN = P[d];
    assign o[d] = X + 32'(XI) + XB + 32'(XS) + XA + 32'(XU) + XP + X3 + XE + XR + 32'(XL) + XC + XN + ML + 32'(i);
    if (d == 1) begin : inner
      localparam int unsigned Y = P[d];
      localparam int unsigned Z = X;
      logic [31:0] w;
      assign w = Y + Z;
    end
  end
endmodule
module top (input logic [7:0] i, output logic [2:0][31:0] o0, output logic [2:0][31:0] o1);
  sub u0 (.i(i), .o(o0));
  sub #(.P({32'd7, 32'd8, 32'd9}), .PB('{default: 8'd2})) u1 (.i(i), .o(o1));
endmodule
