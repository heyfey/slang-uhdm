package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
endpackage
module m1 #(parameter logic [3:0] P [2] = p::A) (output logic [3:0] y);
  assign y = P[0];
endmodule
module m2 #(parameter logic [3:0] R [2] = p::A) (output logic [3:0] y);
  assign y = R[1];
endmodule
module dut (output logic [3:0] y0, y1);
  m1 a (.y(y0));
  m2 b (.y(y1));
endmodule
