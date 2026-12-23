package pk;
  parameter logic [127:0] P = {64'(8'h5), 64'(8'h6)};
endpackage
module dut (output logic [7:0] o);
  assign o = 8'h0;
endmodule
