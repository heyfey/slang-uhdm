package p1;
  parameter logic [3:0] X = {4'h1, 4'h2};
endpackage
module dut (output logic [3:0] q);
  assign q = p1::X;
endmodule
