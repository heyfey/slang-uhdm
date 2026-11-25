package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
endpackage
module sub #(parameter logic [3:0] P [2] = '{4'h0, 4'h0}) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
module mid #(parameter logic [3:0] Q [2] = p::A) (output logic [3:0] y);
  sub #(.P(Q)) u (.y(y));
endmodule
module dut (output logic [3:0] y0);
  mid #(.Q('{4'h9, 4'h8})) m (.y(y0));
endmodule
