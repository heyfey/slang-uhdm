module sub #(parameter logic [7:0] P [3] = '{8'h0, 8'h1, 8'h2}) (output logic [7:0] a, output logic [7:0] c);
  assign a = P[0];
  assign c = P[2];
endmodule
module top(output logic [7:0] a1, output logic [7:0] c1);
  localparam int A = 4, B = 6;
  sub #(.P('{A + 1, B * 2, 8'hF0})) o1(a1, c1);
endmodule
