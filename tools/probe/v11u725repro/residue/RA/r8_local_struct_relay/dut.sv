typedef struct packed { logic [3:0] a; logic [3:0] b; } u_t;
module c #(parameter u_t Y [2] = '{default: '0}) (output logic [3:0] o);
  assign o = Y[0].a;
endmodule
module dut #(parameter u_t X [2] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}}) (output logic [3:0] o);
  c #(.Y(X)) u (.o(o));
endmodule
