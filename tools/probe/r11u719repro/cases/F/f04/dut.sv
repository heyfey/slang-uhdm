package pk;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } n_t;
endpackage
module prep (input logic [7:0] w, output logic [3:0] o);
  assign o = pk::n_t'(w);
endmodule
module top (input logic [7:0] w, output logic [3:0] o);
  prep u (.w(w), .o(o));
endmodule
