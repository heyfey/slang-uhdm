module top(output logic o);
  parameter P = 'h1f;
  localparam RD = P;
  assign o = RD > 3;
endmodule
