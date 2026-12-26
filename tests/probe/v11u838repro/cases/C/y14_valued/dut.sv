module top(input enum logic [3:0] {A = 4'd3, B = 4'd9} p, output logic o);
  assign o = (p == B);
endmodule
