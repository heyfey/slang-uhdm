module top(output logic [31:0] n);
  parameter p = 1.5;
  assign n = $bits(p);
endmodule
