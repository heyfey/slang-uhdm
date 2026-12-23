module top(output logic [3:0] o);
  localparam int A = 1, B = 0;
  localparam logic [3:0] P = A -> B;
  assign o = P;
endmodule
