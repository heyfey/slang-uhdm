package pk;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef enum { B0, B1, B2, B3 } f_t;
  parameter int N = 4;
endpackage
module ch #(parameter int W = 1, parameter int V = 2)(output logic [W+V:0] o);
  assign o = '0;
endmodule
module top(output logic [5:0] a [3]);
  import pk::*;
  for (genvar i = 0; i < 3; i++) begin : g
    ch #(.W(A2+1)) u (.o(a[i]));
  end
endmodule
