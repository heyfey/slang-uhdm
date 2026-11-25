module child #(parameter int R = 1) (input logic [3:0] a, output logic [3:0] o);
  localparam int K = 2;
  logic [3:0] m [K:0];
  assign m[0] = a;
  assign o = m[0];
endmodule
module top(input logic [3:0] a, output logic [3:0] o1, output logic [3:0] o2);
  child u1(.a(a), .o(o1));
  child #(.R(4)) u2(.a(a), .o(o2));
endmodule
