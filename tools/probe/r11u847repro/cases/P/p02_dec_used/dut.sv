module top (output logic u);
  parameter [3:0] p = 4'd0;
  assign u = $isunknown(p);
endmodule
