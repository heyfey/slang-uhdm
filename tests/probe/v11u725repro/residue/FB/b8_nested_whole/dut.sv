package p;
  typedef struct packed { logic [3:0] n; } in_t;
  typedef struct packed { logic [7:0] a; in_t inner; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, inner: '{n: 4'd3}}, '{a: 8'h3, inner: '{n: 4'd5}}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output logic [3:0] o);
  assign o = X[1].inner;
endmodule
