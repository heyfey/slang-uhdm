package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t x; logic y; } s_t;
endpackage
module leaf import p::*; (input t_t a, output t_t b, output logic [4:0] c);
  localparam int LB = $bits(t_t);
  for (genvar i = 0; i < $bits(t_t); i++) begin : g
    assign b[i] = ~a[i];
  end
  for (genvar j = 0; j < $bits(p::s_t); j++) begin : h
    assign c[j] = a[0];
  end
  for (genvar k = 0; k < $bits(t_t) - 1; k++) begin : m
    logic q;
    assign q = a[k];
  end
  if ($bits(t_t) > 2) begin : big
    logic z;
    assign z = a[LB-1];
  end
  case ($bits(s_t))
    5: begin : five
      logic v;
      assign v = a[1];
    end
    default: begin : other
      logic v;
      assign v = a[2];
    end
  endcase
endmodule
module dut import p::*; (input t_t a, output t_t b, output logic [4:0] c, output t_t d);
  logic [4:0] c2;
  leaf u0 (.a(a), .b(b), .c(c));
  leaf u1 (.a(b), .b(d), .c(c2));
endmodule
