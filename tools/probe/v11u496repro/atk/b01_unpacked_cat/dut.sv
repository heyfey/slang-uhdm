package p1;
  parameter logic [3:0] X [2] = {4'h1, 4'h2};
endpackage
module dut (output logic [3:0] o);
  assign o = p1::X[0];
endmodule
