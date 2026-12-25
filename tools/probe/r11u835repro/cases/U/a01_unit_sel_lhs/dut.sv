parameter int foo = 32'H7fFF;
module top(output logic signed [31:0] o);
  assign o[15:0] = foo;
endmodule
