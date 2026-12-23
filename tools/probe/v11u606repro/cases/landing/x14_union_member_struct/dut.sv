package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef union packed { s_t s; logic [7:0] v; } cfg_t;
  function automatic cfg_t f(logic [3:0] x);
    s_t t;
    t = '{a: x, b: 4'd1};
    f = t;
  endfunction
endpackage
module dut(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(4'd5);
  assign o = 0;
endmodule
