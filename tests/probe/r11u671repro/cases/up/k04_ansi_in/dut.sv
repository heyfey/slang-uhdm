parameter int unsigned ZB = 6;
module dut (input logic [31:ZB] a, output logic o);
  assign o = a[6];
endmodule
