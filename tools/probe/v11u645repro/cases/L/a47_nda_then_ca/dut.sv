module top(output logic [3:0] o, output logic [3:0] p);
  let A = 1;
  wire [3:0] w = A;
  assign o = A;
  assign p = w;
endmodule
