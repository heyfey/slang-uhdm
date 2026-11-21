module sub #(parameter P = 1) (output logic [15:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top (output logic [15:0] o1, o2, o3);
  sub #(.P(8'h12)) u1(o1);
  sub #(.P(4'h1)) u2(o2);
  sub u3(o3);
endmodule
