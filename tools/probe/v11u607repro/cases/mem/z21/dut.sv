package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t mk(); mk = '{a: 1, b: 2}; endfunction
endpackage
module top #(parameter pk::cfg_t K = pk::mk()) (output logic [31:0] o);
  typedef logic [K.b-1:0] t;
  localparam int N = $bits(t);
  assign o = N;
endmodule
