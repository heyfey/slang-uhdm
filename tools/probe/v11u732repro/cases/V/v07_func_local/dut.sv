package ps;
  typedef struct packed { logic [7:0] a; } s_t;
endpackage
module m #(parameter type T = logic)
  (input T [3:0] a_i, output logic [63:0] o);
  function automatic logic [15:0] f(input logic [15:0] z);
    T [1:0] fl;
    fl = z;
    return fl;
  endfunction
  assign o = 64'(a_i);
endmodule
module dut (input logic [63:0] x, output logic [63:0] o);
  typedef ps::s_t sa_tttt;
  m #(.T(sa_tttt)) u0 (.a_i(x[31:0]), .o(o));
endmodule
