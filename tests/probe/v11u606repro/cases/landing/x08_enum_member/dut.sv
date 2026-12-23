package p;
  typedef enum logic [1:0] {A, B, K} e_t;
  typedef struct packed { e_t e; logic [5:0] n; } cfg_t;
  function automatic cfg_t f(logic [5:0] x);
    f = '{e: K, n: x};
  endfunction
endpackage
module dut(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(6'd9);
  assign o = 0;
endmodule
