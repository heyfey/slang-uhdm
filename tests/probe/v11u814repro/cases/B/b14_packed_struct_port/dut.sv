typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
module snk (input st_t d, output logic [7:0] q);
  assign q = d;
endmodule

module mid #(parameter int SH = 2) (output logic [7:0] q);
  snk s0(.d({4'b0001 << SH, 4'b1}), .q(q));
endmodule

module top(output logic [7:0] q);
  mid #(.SH(5)) m(.q(q));
endmodule
