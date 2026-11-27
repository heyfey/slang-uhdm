// a bound N-1 with N a function-local... no: two parameters, (N+M)-1
module dut #(parameter int N = 2, parameter int M = 1) (input logic [N+M-1:0][1:0] a, output logic [N+M-1:0][1:0] o);
  typedef enum logic [1:0] { E0, E1 } e_t;
  function automatic e_t [N+M-1:0] f(e_t [N+M-1:0] in);
    e_t [N+M-1:0] r;
    r = in;
    return r;
  endfunction
  assign o = f(a);
endmodule
