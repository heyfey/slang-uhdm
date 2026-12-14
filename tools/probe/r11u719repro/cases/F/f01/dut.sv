package pk;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } n_t;
endpackage
module prep #(parameter type T = logic) (input logic [7:0] w, output T o);
  for (genvar i = 0; i < 1; i++) begin : g
    assign o = T'(w);
  end
endmodule
module top (input logic [7:0] w, output logic [3:0] o);
  prep #(.T(pk::n_t)) u (.w(w), .o(o));
endmodule
