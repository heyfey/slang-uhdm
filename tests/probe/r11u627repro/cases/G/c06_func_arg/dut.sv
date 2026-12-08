typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic [7:0] o);
  function automatic logic [7:0] f(T [1:0] p);
    return p[0].a;
  endfunction
  T [1:0] x;
  assign x = '0;
  assign o = f(x);
endmodule
