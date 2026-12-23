package pk;
  parameter logic [125:0] P = {63'(8'h5), 63'(8'h6)};
endpackage
module dut (output logic [7:0] o);
  assign o = 8'h0;
endmodule
