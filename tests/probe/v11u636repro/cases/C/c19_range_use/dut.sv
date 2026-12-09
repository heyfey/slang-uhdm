package pk;
  parameter int A = 3;
  parameter int B = 5;
endpackage
module top(output logic [7:0] o);
  localparam int P = $clog2(pk::A + 1);
  logic [P:0] x;
  assign x = '0;
  assign o = P;
endmodule
