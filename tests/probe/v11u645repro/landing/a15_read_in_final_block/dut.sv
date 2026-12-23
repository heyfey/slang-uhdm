module top(output logic [3:0] o);
  let A = 1;
  logic [3:0] v;
  assign o = 4'd0;
  final v = A;
endmodule
