// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [15:0] out);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  s_t v;
  assign v = $unsigned({4'h5, 4'h3});
  assign out = v;
endmodule
