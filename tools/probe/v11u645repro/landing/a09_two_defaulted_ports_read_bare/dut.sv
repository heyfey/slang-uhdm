module top(output logic [3:0] o);
  let A(x = 4'd3, y = 4'd1) = x + y;
  assign o = A;
endmodule
