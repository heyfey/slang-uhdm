package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
endpackage
module leaf #(parameter logic [3:0] P [2] = '{4'h0, 4'h0}) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
module mid #(parameter logic [3:0] P [2] = '{4'h7, 4'h7}) (output logic [3:0] y);
  leaf #(.P(P)) l (.y(y));
endmodule
module dut #(parameter logic [3:0] Q [2] = p::A) (output logic [3:0] y);
  mid #(.P(Q)) m (.y(y));
endmodule
