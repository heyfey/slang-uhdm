module child #(parameter int N = 4, parameter logic [N-1:0] P = 10/0) (output logic [N-1:0] o);
  assign o = P;
endmodule
module top(output logic [3:0] o1, output logic [7:0] o2);
  child #(.N(4)) u1(.o(o1));
  child #(.N(8)) u2(.o(o2));
endmodule
