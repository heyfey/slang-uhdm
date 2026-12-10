package pk;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef enum { B0, B1, B2, B3 } f_t;
  parameter int N = 4;
endpackage
module ch #(parameter int W = pk::A2+1, parameter int V = pk::B1+1)(output logic [W+V:0] o);
  assign o = '0;
endmodule
module top(output logic [5:0] a, output logic [7:0] b);
  import pk::*;
  ch u1 (.o(a));
  ch #(.W(B3+2)) u2 (.o(b));
endmodule
