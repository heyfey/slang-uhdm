module top (output logic [3:0] o);
  typedef struct packed { logic a; logic b; logic [3:0] c; } e_t;
  localparam e_t EA = '{ a: 1'b0, b: 1'b1, c: 4'd3 };
  assign o = EA[1 +: 4];
endmodule
