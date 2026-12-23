package p1;
  parameter logic [39:0] X = {40{1'b1}};
  parameter logic [39:0] Y = {8'h1, 32'h2};
endpackage
module dut (input logic [39:0] i, output logic o, output logic o2);
  import p1::*;
  assign o = (i == X);
  assign o2 = (i == Y);
endmodule
