package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module child #(parameter int unsigned X = 1) (output logic [31:0] o);
  localparam p::cfg_t C = p::f(X, 32);
  assign o = 0;
endmodule
module dut(output logic [31:0] o, output logic [31:0] o2);
  child #(.X(3)) u1(.o(o));
  child #(.X(9)) u2(.o(o2));
endmodule
