// module localparam struct (> 64 bits) built by a package function
package p;
  typedef struct packed { logic [31:0] A; logic [31:0] B; logic [7:0] C; } cfg_t;
  function automatic cfg_t mk(int unsigned a, int unsigned b);
    mk = '{A: a, B: b, C: 8'h5A};
  endfunction
endpackage
module top(output logic [7:0] o);
  localparam p::cfg_t CFG = p::mk(32'd7, 32'd9);
  assign o = CFG.C;
endmodule
