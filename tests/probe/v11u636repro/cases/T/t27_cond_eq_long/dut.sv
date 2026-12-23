package pk;
  parameter int A = 3;
  parameter int B = 5;
endpackage
module top(output logic [7:0] o);
  localparam int S = 4;
  localparam int P = (S == pk::B) ? 1 : $clog2(S / pk::A);
  assign o = P;
endmodule
