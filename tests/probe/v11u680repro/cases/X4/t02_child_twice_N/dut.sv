module ch #(parameter N = 2)(output logic [7:0] o);
  logic [7:0] v [0:N-1];
  assign v = '{default: 8'h10};
  assign o = v[0];
endmodule
module top(output logic [7:0] o0, output logic [7:0] o1);
  ch c0(.o(o0));
  ch #(.N(3)) c1(.o(o1));
endmodule
