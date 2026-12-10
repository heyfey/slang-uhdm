module top(output logic [7:0] o);
  enum logic [7:0] {D0 = 'sd5, D1} dv;
  assign dv = D1;
  assign o = dv;
endmodule
