module top(output logic [3:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } cfg_t;
  localparam cfg_t C = '{a: 4'd3, b: 4'd5};
  assign o = C.b ^ C.a;
endmodule
