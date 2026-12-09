module sub(output logic [3:0] o);
  let A = 2;
  assign o = A;
endmodule
module top(output logic [3:0] o, output logic [3:0] q);
  let A = 1;
  assign o = A;
  sub u (.o(q));
endmodule
