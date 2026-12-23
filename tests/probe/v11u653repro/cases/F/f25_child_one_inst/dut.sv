module sub(output logic [7:0] q);
  typedef enum logic [2:0] {CA, CB = 3'd6} c_t;
  assign q[2:0] = CB;
endmodule
module top(output logic [7:0] q);
  sub u(.q(q));
endmodule
