module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef logic [3:0] n_t;
  typedef n_t [1:0][1:0] b22_t;
  function automatic logic [15:0] f(input logic [15:0] x);
    b22_t l;
    l = x;
    return l;
  endfunction
  logic [15:0] s;
  always_comb s = f(16'h1);
endmodule
