module top(output logic [7:0] o);
  localparam A = 6, B = 3;
  assign o[(A ^ B):0] = '1;
  assign o[7:(A^B)+1] = '0;
endmodule
