module top(output logic [3:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } cfg_t;
  localparam cfg_t C = cfg_t'(8'h35);
  assign o = C.b & 4'd1;
endmodule
