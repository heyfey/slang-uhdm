module top(output logic [7:0] o);
  typedef union packed { logic [7:0] a; struct packed { logic [3:0] x, y; } s; } u_t;
  localparam u_t p = 8'd3 % 0;
  assign o = p;
endmodule
