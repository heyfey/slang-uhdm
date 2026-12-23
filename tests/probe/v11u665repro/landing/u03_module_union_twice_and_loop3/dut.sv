module ch(input logic [7:0] a, output logic [7:0] q);
  typedef union packed { logic [7:0] u; logic signed [7:0] s; } u_t;
  assign q = u_t'(a);
endmodule
module top(input logic [7:0] a, output logic [7:0] o [5]);
  for (genvar i = 0; i < 3; i++) begin : l
    ch c (.a(a), .q(o[i]));
  end
  ch c3 (.a(a), .q(o[3]));
  ch c4 (.a(a), .q(o[4]));
endmodule
