module sub #(parameter int W = 4) (output logic [W-1:0] q);
  typedef enum logic [1:0] {SA, SB = 2'd3} st_t;
  assign q[1:0] = SB;
endmodule
module top(output logic [3:0] a, output logic [7:0] b);
  sub #(.W(4)) u1(.q(a));
  sub #(.W(8)) u2(.q(b));
endmodule
