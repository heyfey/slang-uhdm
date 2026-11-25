package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
endpackage
module sub #(parameter logic [3:0] P [2] = p::A) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
module dut(output logic [3:0] y0, y1);
  sub #(.P('{4'h3, 4'h4})) u0(.y(y0));
  sub u1(.y(y1));
endmodule
