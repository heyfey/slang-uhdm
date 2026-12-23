module top(output logic o);
  localparam struct packed { logic [1:-1] a; } P = '0;
  assign o = P.a[0];
endmodule
