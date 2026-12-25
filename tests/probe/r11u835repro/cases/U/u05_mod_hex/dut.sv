module top(output logic signed [31:0] o);
  parameter int foo = 32'H7fFF;
  assign o = foo;
endmodule
