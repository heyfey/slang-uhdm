package p;
  typedef struct packed { int unsigned a; logic [7:0] b; } cfg_t;
  function automatic cfg_t f(int unsigned x);
    f = '{int unsigned: x, default: 8'd1};
  endfunction
endpackage
module dut(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(7);
  assign o = 0;
endmodule
