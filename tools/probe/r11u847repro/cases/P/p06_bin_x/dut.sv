module top (output logic u);
  parameter [3:0] p = 4'b000x;
  assign u = $isunknown(p);
endmodule
