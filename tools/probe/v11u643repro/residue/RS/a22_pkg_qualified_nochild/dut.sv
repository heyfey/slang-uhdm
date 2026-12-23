package p;
  parameter int W = 9;
endpackage
module mid #(parameter int Z = 1) (input logic [p::W:0] d, output logic wr);
  assign wr = d[0];
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
