module top(output logic [15:0] o);
  parameter P = 'h1f;
  localparam RD = P;
  localparam Z = RD + 1;
endmodule
