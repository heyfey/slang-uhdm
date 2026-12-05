package cp;
  parameter logic [1:0][3:0][7:0] R3 = 64'h0102030405060708;
endpackage
module dut (output logic [7:0] o);
  assign o = cp::R3[1][0];
endmodule
