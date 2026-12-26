// parameters and localparams whose type is written as a range only, with
// and without signing, in the parameter port list and in the body, read
// whole, by a bit and by a part, and overridden from an instance
module sub #(parameter [7:0] P = 8'h5a, parameter signed [3:0] S = -2,
             parameter [0:0] ONE = 1'b1, parameter [15:8] HI = 8'hc3,
             parameter Q = 5)
            (input logic [7:0] i, output logic [7:0] o, output logic [3:0] s);
  localparam [7:0] L = P ^ 8'hff;
  localparam [3:0] N = P[7:4];
  localparam signed [7:0] W = S;
  assign o = (i & L) | {4'b0, N} | HI;
  assign s = ONE ? W[3:0] : Q[3:0];
endmodule
module top(input logic [7:0] i, output logic [7:0] o, output logic [3:0] s,
           output logic [7:0] o2, output logic [3:0] s2);
  parameter [2:0] T = 3'd6;
  sub u0 (.i(i), .o(o), .s(s));
  sub #(.P({5'b0, T}), .S(4'sd3), .ONE(1'b0), .Q(9)) u1 (.i(i), .o(o2), .s(s2));
endmodule
