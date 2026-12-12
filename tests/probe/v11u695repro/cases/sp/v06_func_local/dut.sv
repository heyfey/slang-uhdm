module top (output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  function automatic ctrl_t f();
    ctrl_t t [2];
    t = '{default: D};
    return t[1];
  endfunction
  assign o = f();
endmodule
