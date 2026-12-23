package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
  parameter logic [3:0] B [2] = '{4'h5, 4'h6};
endpackage
module sub #(parameter logic [3:0] P [2] = p::A) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
module dut (output logic [3:0] y0, y1, y2);
  sub u0 (.y(y0));
  sub #(.P(p::B)) u1 (.y(y1));
  sub u2 (.y(y2));
endmodule
