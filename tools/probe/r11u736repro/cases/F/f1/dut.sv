package q;
  typedef struct packed { logic [1023:0] base; logic [1:0] n; } cfg_t;
  localparam cfg_t C = '{ base: 1024'({64'h8000_0000}), n: 2'd1 };
endpackage
module top(output logic o);
  assign o = q::C.n[0];
endmodule
