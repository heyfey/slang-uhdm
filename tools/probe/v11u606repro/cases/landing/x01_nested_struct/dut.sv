package p;
  typedef struct packed { logic [7:0] lo; logic [7:0] hi; } in_t;
  typedef struct packed { in_t i; logic [15:0] t; } cfg_t;
  function automatic cfg_t f(logic [7:0] x);
    f = '{i: '{lo: x, hi: 8'd2}, t: 16'd3};
  endfunction
endpackage
module dut(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(8'd5);
  assign o = 0;
endmodule
