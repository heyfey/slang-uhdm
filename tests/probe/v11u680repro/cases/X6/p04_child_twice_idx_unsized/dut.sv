module ch #(parameter W = 4)(output logic [2*W-1:0] o);
  logic [1:0][W-1:0] cw = '{0: 'h1, 1: 'h2};
  assign o = cw;
endmodule
module top(output logic [7:0] o0, output logic [15:0] o1);
  ch c0(.o(o0));
  ch #(.W(8)) c1(.o(o1));
endmodule
