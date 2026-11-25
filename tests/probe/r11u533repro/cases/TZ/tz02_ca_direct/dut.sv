module top(output logic [7:0] o1, output logic [7:0] o2);
  localparam logic [7:0] A = '0;
  localparam logic [7:0] B = '1;
  assign o1 = A;
  assign o2 = B;
endmodule
