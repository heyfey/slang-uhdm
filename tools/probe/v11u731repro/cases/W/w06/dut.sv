module top(output logic [7:0] o);
  localparam type T = union packed { logic [7:0] a; logic [7:0] b; };
  localparam T P = 8'd1;
  localparam T J = 8'd2;
  assign o = P.a ^ J.b;
endmodule
