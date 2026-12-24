package pc;
  typedef struct packed { logic [7:0] d; logic p; } w_t;
  localparam w_t Z = '{d: 8'h00, p: 1'b0};
  localparam w_t F = '{d: 8'hFF, p: 1'b1};
  function automatic logic [8:0] first(input w_t a [2]); return a[0]; endfunction
endpackage
module child import pc::*; (input logic s, output logic [8:0] o);
  w_t m [2];
  w_t n [0:2];
  always_comb begin
    m = '{default: Z};
    n = '{0: F, default: Z};
    if (s) m = '{default: F};
  end
  assign o = first(m) ^ n[0];
endmodule
module y02 (input logic [1:0] s, output logic [8:0] o0, o1);
  import pc::*;
  w_t top_v [2] = '{default: F};
  child c0 (s[0], o0);
  child c1 (s[1], o1);
  initial top_v = '{default: Z};
endmodule
