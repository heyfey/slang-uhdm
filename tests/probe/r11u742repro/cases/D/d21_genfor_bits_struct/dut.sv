package p;
  typedef struct packed { logic [3:0] x; } s_t;
endpackage
module leaf import p::*; (input logic [3:0] a, output logic [3:0] b);
  for (genvar i = 0; i < $bits(s_t); i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
