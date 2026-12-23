package p1;
  parameter logic [3:0] X = {-2'sd1, 2'b01};
endpackage
module dut (output logic [3:0] o);
  assign o = p1::X;
endmodule
