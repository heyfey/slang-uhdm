package p;
  typedef struct packed { logic [99:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'b1010x010, b: 8'h2}, '{a: 100'h3, b: 8'h4}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output [15:0] o);
  assign o = X[0].a;
endmodule
