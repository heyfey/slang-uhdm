module top(output logic [31:0] n);
  parameter p = 16'h1234;
  assign n[7:0] = $bits(p);
  assign n[31:8] = '0;
endmodule
