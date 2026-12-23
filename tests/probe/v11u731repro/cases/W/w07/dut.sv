module top(output logic [7:0] o);
  localparam type T = union packed { logic [7:0] a; logic [7:0] b; };
  localparam T P = 8'd1;
  assign o = P.a;
endmodule
