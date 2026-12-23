typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic [7:0] o);
  function automatic T [1:0] f(logic [7:0] v);
    T [1:0] r;
    r = '0;
    r[0].a = v;
    return r;
  endfunction
  T [1:0] x;
  assign x = f(8'h5);
  assign o = x[0].a;
endmodule
