package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
  parameter logic [3:0] B [2] = '{4'h5, 4'h6};
endpackage
module sub #(parameter logic [3:0] P [2] = '{4'h0, 4'h0}) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
module mid #(parameter logic [3:0] Q [2] = p::A) (output logic [3:0] y);
  sub #(.P(Q)) u (.y(y));
endmodule
module dut (output logic [3:0] y0, y1);
  mid ma (.y(y0));
  mid #(.Q(p::B)) mb (.y(y1));
endmodule
