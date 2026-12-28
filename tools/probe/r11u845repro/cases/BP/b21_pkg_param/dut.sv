package pk;
  parameter p = 16'h1234;
endpackage

module top(output logic [31:0] n);
  assign n = $bits(pk::p);
endmodule
