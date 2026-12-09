package pk;
  parameter int A = 3;
  parameter int B = 5;
endpackage
module top(output logic [7:0] o);
  localparam int P = $countones(pk::A * 2);
  assign o = P;
endmodule
