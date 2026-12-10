module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  function automatic logic [pt.hi:0] f(input logic [pt.hi:0] a);
    return a;
  endfunction
  logic [pt.hi:0] v;
  assign o = f(v)[0];
endmodule
