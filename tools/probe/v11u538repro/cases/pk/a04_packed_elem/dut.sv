package p;
  parameter logic [1:0][3:0] A [2] = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}};
endpackage
module dut #(parameter logic [1:0][3:0] P [2] = p::A) (output logic [7:0] y);
  assign y = P[0];
endmodule
