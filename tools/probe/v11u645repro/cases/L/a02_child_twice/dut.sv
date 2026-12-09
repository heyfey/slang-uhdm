module child(output logic [3:0] o);
  let K = 3;
  assign o = K;
endmodule
module top(output logic [3:0] o1, output logic [3:0] o2);
  child u1(.o(o1));
  child u2(.o(o2));
endmodule
