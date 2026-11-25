module child #(parameter int R = 3) (input logic [3:0] a, output logic [3:0] o);
  logic [3:0] m [R:0];
  assign m[0] = a;
  assign o = m[0];
endmodule
module top (input logic [3:0] a, output logic [3:0] o);
  child #(.R(5)) u(.a(a), .o(o));
endmodule
