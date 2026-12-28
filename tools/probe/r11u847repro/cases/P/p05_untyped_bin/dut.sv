module top (output logic u);
  parameter p = 4'b0000;
  assign u = $isunknown(p);
endmodule
