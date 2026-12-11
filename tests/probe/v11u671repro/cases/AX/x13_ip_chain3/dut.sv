module ch #(parameter [1:0][7:0] P = 16'h0102) (output logic [15:0] o);
  assign o = P;
endmodule
module m2(output logic [15:0] o);
  ch #(.P(16'h0506)) c(.o(o));
endmodule
module m3(output logic [15:0] o);
  m2 c(.o(o));
endmodule
module top(output logic [15:0] o);
  m3 c(.o(o));
endmodule
