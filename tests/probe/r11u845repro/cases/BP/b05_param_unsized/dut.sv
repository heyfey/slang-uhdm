module top(output logic [31:0] n);
  parameter p = 5;
  assign n = $bits(p);
endmodule
