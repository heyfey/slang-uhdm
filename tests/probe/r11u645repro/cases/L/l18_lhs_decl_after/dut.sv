module top(output logic [3:0] o);
  let A = 1;
  wire [3:0] w;
  assign w = A;
  assign o = w;
endmodule
