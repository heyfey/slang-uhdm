module top (output logic u);
  parameter logic [3:0] p = 4'b0000;
  assign u = $isunknown(p);
endmodule
