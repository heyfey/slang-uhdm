package pk;
  parameter int A = 3;
  parameter int B = 5;
endpackage
module ch #(parameter int Q = 0)(output logic [7:0] o);
  localparam int P = pk::A > Q ? 4 : pk::B;
  assign o = P;
endmodule
module top(output logic [7:0] o, output logic [7:0] o2);
  ch c1(.o(o));
  ch #(.Q(9)) c2(.o(o2));
endmodule
