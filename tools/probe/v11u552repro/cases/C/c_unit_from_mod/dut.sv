parameter int A = 5;
module top(output logic o);
  localparam int A2 = 6;
  localparam M = A2;
  localparam N = A;
  assign o = 1'b0;
endmodule
