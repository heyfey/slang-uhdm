module leaf #(
  parameter bit         A = 1,
  parameter bit         B = '0,
  parameter logic       C = '1,
  parameter bit [0:0]   D = '0,
  parameter bit [3:0]   E = '0,
  parameter int         F = 0
) (input logic i, output logic o);
  assign o = (i & A) | B | C | D[0] | E[0] | F[0];
endmodule
module mid #(
  parameter bit       MB = '0,
  parameter logic     MC = '1,
  parameter bit       MX = 1'b0,
  parameter bit [3:0] ME = '0
) (input logic i, output logic [3:0] o);
  leaf #(.B(MB), .C(MC), .E(ME)) u0 (.i, .o(o[0]));
  leaf #(.B(MX), .D(MB))        u1 (.i, .o(o[1]));
  leaf                          u2 (.i, .o(o[2]));
  for (genvar g = 0; g < 1; g++) begin : gl
    leaf #(.B(MB)) u3 (.i, .o(o[3]));
  end
endmodule
module top (input logic i, output logic [3:0] o, output logic [3:0] p, output logic [3:0] q);
  mid                 u_a (.i, .o(o));
  mid #(.MB('0))      u_b (.i, .o(p));
  mid #(.MB('1), .MC('0), .ME('1)) u_c (.i, .o(q));
endmodule
