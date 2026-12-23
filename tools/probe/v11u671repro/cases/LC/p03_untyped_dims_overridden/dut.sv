module sub #(parameter [1:0][7:0] P = 16'h0) (output logic [15:0] o);
  assign o = P;
endmodule
module top(output logic [15:0] a, output logic [15:0] b, output logic [15:0] c, output logic [15:0] d [2]);
  localparam [15:0] V = 16'h0A0B;
  sub u0(.o(a));
  sub #(.P(V)) u1(.o(b));
  sub #(.P({8'h01, 8'h02})) u2(.o(c));
  for (genvar i = 0; i < 2; i++) begin : g
    sub #(.P(16'h0100 + i)) u(.o(d[i]));
  end
endmodule
