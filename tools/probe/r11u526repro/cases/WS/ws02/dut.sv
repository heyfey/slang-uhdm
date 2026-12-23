// package struct (<= 64 bits) built by a constant function
package p;
  typedef struct packed { logic [15:0] A; logic [7:0] C; } cfg_t;
  function automatic cfg_t mk(int unsigned a);
    mk = '{A: a, C: 8'h5A};
  endfunction
  localparam cfg_t CFG = mk(32'd7);
endpackage
module top(output logic [7:0] o);
  assign o = p::CFG.C;
endmodule
