// package struct (> 64 bits) built by a constant function, module reads a member
package p;
  typedef struct packed { logic [31:0] A; logic [31:0] B; logic [7:0] C; } cfg_t;
  function automatic cfg_t mk(int unsigned a, int unsigned b);
    mk = '{A: a, B: b, C: 8'h5A};
  endfunction
  localparam cfg_t CFG = mk(32'd7, 32'd9);
endpackage
module top(output logic [7:0] o);
  assign o = p::CFG.C;
endmodule
