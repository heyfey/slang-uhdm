module sub #(parameter logic [3:0] W = 4'd1) (output logic [7:0] q);
  typedef enum logic [3:0] {PA = W, PB} p_t;
  assign q[3:0] = PB;
  assign q[7:4] = '0;
endmodule
module top(output logic [7:0] a, output logic [7:0] b);
  sub #(.W(4'd1)) u1(.q(a));
  sub #(.W(4'd5)) u2(.q(b));
endmodule
