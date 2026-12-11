parameter ZB = 6;
module dut (output logic o);
  logic [31:ZB] v;
  assign o = v[6];
endmodule
