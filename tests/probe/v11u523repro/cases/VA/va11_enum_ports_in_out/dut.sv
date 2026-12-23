package p;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
endpackage
module child(input p::e_t [1:0] i [2], output p::e_t [1:0] o [2]);
  assign o[0] = i[1];
  assign o[1] = i[0];
endmodule
module top(input logic [3:0] d, output logic [7:0] o);
  p::e_t [1:0] a [2], b [2];
  assign a[0] = d;
  assign a[1] = ~d;
  child u(.i(a), .o(b));
  assign o = {b[0], b[1]};
endmodule
