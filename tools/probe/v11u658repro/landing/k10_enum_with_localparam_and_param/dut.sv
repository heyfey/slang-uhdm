package pk;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef enum { B0, B1, B2, B3 } f_t;
  parameter int N = 4;
endpackage
module ch #(parameter int W = 1, parameter int V = 2)(output logic [W+V:0] o);
  assign o = '0;
endmodule
module top #(parameter int P = 1)(output logic [8:0] a);
  import pk::*;
  localparam int L = 2;
  ch #(.W(A2+L), .V(B1+P)) u (.o(a));
endmodule
