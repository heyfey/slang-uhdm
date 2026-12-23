module ch (input real i);
endmodule
module top (output logic [31:0] q);
  ch u(.i(2));
  assign q = 0;
endmodule
