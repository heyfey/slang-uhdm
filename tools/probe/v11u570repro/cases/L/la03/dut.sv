// enum member
package pk;
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef struct packed { e_t K; int unsigned W; } src_s;
  typedef struct packed { e_t K; int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.K = c.K;
    r.W = c.W;
    return r;
  endfunction
  localparam src_s SRC = '{K: A2, W: 32'd4};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
