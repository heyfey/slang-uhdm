parameter int unsigned ZB = 6;
module dut (output logic o);
  wire [31:ZB] v;
  assign v = '0;
  assign o = v[6];
endmodule
