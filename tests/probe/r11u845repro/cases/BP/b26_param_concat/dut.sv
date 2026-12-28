module top(output logic [31:0] n);
  parameter p = 16'h1234;
  assign n = {$bits(p), 1'b0};
endmodule
