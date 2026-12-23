// a function local packed array of an enum ranged by a module parameter; the return is a plain vector
module dut #(parameter int N = 4) (input logic [N-1:0][1:0] a, output logic [1:0] o);
  typedef enum logic [1:0] { E0 = 2'd0, E1 = 2'd1 } e_t;
  function automatic logic [1:0] f(logic [N-1:0][1:0] in);
    e_t [N-1:0] r;
    r = in;
    return r[0];
  endfunction
  assign o = f(a);
endmodule
