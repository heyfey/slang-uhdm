package pa;
  typedef struct packed { logic [1:0] h; logic [1:0] l; } s_t;
  function automatic s_t fs(int unsigned n);
    automatic s_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pa::s_t C = pa::fs(1);
  assign o = '0;
endmodule
