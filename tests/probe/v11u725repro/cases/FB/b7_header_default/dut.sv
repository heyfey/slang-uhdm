package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module dut #(parameter p::s_t X [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}}) (output logic [7:0] o);
  assign o = X[1].b;
endmodule
