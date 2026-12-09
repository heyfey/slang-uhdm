module leaf #(parameter type T = logic) (input logic [3:0] i, output logic [3:0] o);
  function automatic logic [3:0] f(input T v);
    return v;
  endfunction
  assign o = f(i);
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
