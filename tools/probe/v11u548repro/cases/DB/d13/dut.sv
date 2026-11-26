module child #(parameter int A = 4, parameter int B = 3) (output logic [31:0] n);
  typedef struct packed { logic [A-1:0] x; logic [B-1:0] y; } e_t;
  assign n = $bits(e_t);
endmodule
module dut (output logic [31:0] n, output logic [31:0] q);
  child u (.n(n));
  child #(.A(1), .B(2)) v (.n(q));
endmodule
