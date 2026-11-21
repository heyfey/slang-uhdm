package p1;
  parameter logic [7:0] X = {2'b11, 2'b10};
endpackage
module dut (output logic [7:0] q);
  assign q = p1::X;
endmodule
