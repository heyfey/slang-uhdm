module ch #(parameter [1:0][7:0] P = 16'h0102) (output logic [15:0] o);
  assign o = P;
endmodule
module top(output logic [15:0] o [2]);
  ch #(.P(16'h0304)) u [2] (.o(o));
endmodule
