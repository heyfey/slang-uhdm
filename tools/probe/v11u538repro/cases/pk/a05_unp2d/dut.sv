package p;
  parameter logic [3:0] A [2][2] = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}};
endpackage
module dut #(parameter logic [3:0] P [2][2] = p::A) (output logic [3:0] y);
  assign y = P[1][0];
endmodule
