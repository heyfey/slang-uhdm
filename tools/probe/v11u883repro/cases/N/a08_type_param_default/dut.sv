module t #(parameter type T = logic [4:0]) (input logic [4:0] v, output logic [4:0] o);
  typedef struct packed { logic [3:0] a; logic b; } u_t;
  wire T w;
  assign w = v;
  assign o = w;
endmodule
