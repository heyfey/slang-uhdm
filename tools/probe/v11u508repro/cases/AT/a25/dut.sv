module child #(parameter int a = 2) (output logic [a:0] o);
  localparam int b = a + 1;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
  e_t s;
  assign o = '0;
endmodule
module top(output logic [4:0] o1, output logic [2:0] o2);
  child #(.a(4)) c1 (.o(o1));
  child c2 (.o(o2));
endmodule
