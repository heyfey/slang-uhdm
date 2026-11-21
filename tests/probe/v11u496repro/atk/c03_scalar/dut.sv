package p1;
  parameter logic X = {1'b1};
endpackage
module dut (output logic o);
  assign o = p1::X;
endmodule
