module top(output logic y);
  parameter logic [3:0] K0 = 4'd6;
  assign y = K0[1];
endmodule
