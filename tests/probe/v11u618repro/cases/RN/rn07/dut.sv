module child #(parameter int N = 4) (output logic [N-1:0] o);
  typedef logic [N-1:0] v_t;
  parameter v_t P = 10/0;
  assign o = P;
endmodule
module top(output logic [3:0] o1, output logic [5:0] o2);
  child #(.N(4)) u1(.o(o1));
  child #(.N(6)) u2(.o(o2));
endmodule
