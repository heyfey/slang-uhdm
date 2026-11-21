module sub #(parameter A = 1, parameter B = A) (output logic [15:0] o);
  assign o = A + B;
endmodule
module top (output logic [15:0] o);
  sub #(.A(6'd3)) u(o);
endmodule
