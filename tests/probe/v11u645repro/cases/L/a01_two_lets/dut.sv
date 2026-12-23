module top(input logic [3:0] b, output logic [3:0] o, output logic [3:0] p);
  let A = 1;
  let Bq = 2;
  assign o = A;
  assign p = Bq;
endmodule
