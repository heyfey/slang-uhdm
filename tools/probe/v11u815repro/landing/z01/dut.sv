module leaf #(parameter A = 4'd3, parameter int K = 2) (input logic [7:0] i, output logic [7:0] o, output logic [7:0] p);
  localparam B = A + 4'd2;
  localparam C = ~A;
  localparam D = A + A + 1;
  localparam E = B + K;
  logic [7:0] t;
  assign t = i ^ C;
  assign o = t + B;
  assign p = D + E;
endmodule
module y01 (input logic [7:0] i, output logic [7:0] o0, o1, o2, p0, p1, p2);
  leaf u0 (i, o0, p0);
  leaf u1 (i, o1, p1);
  leaf #(.K(5)) u2 (i, o2, p2);
  defparam u1.A = 9;
  defparam u2.A = 14;
endmodule
