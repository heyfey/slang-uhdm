package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
endpackage
module child (input logic [5:0] d, output pk::s_t [1:0] o);
  pk::s_t [1:0] q;
  assign q = d;
  assign o = q;
endmodule
module top (input logic [5:0] d, output logic [17:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    pk::s_t [1:0] w;
    child u (.d, .o(w));
    assign o[6*i +: 6] = w;
  end
endmodule
