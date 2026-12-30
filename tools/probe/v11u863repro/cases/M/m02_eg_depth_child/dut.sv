module sub #(parameter int W = 4, localparam int S = $clog2(W)) (output logic o);
  localparam int L = S + 1;
  localparam int D = 5 - L;
  logic [D:0][7:0] b;
  assign o = 1'b0;
endmodule
module top (output logic o);
  sub #(.W(4)) u (.o(o));
endmodule
