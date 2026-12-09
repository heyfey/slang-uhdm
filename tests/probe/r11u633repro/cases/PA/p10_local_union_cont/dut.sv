module child (input logic [7:0] in1, output logic [7:0] y1);
  typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
  u_t m;
  assign m = in1;
  assign y1 = m.b;
endmodule
module top (input logic [7:0] in1, output logic [7:0] y1);
  child c (.in1(in1), .y1(y1));
endmodule
