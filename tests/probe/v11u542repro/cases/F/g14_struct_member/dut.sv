typedef struct packed { logic x; logic y; } s_t;
function automatic logic f(input s_t s, input logic b);
  if (s.x) return b;
  return s.y;
endfunction
module dut (input s_t a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
