module sub(output logic [3:0] q);
  typedef enum logic [1:0] {SA, SB = 2'd3} st_t;
  assign q[1:0] = SB;
  assign q[3:2] = '0;
endmodule
module top(output logic [3:0] a);
  if (1) begin : g
    sub u(.q(a));
  end
endmodule
