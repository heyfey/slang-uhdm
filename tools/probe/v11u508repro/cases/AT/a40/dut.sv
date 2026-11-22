module m #(parameter int a = 2) (output logic [a:0] o);
  localparam int b = a + 1;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
  e_t s = e1;
  assign o = s;
endmodule
module top(output logic [3:0] o1, output logic [5:0] o2);
  m #(.a(3)) u1 (.o(o1));
  m #(.a(5)) u2 (.o(o2));
endmodule
