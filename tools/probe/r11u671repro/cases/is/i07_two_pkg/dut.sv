package pk;
  parameter [1:0][7:0] P = 16'h1234;
endpackage
module dut (output logic [7:0] o);
  assign o = pk::P[1];
endmodule
