package p;
  typedef struct packed { logic [7:0] m; logic [7:0] n; } s_t;
  parameter s_t CC [2] = '{'{m: 8'b101, n: 8'h2}, '{m: 8'h3, n: 8'h4}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output [64:0] o);
  assign o = X[0].m;
endmodule
