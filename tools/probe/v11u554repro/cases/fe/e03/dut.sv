// a bound N*2-1
module dut #(parameter int N = 2) (input logic [2*N-1:0][1:0] a, output logic [2*N-1:0][1:0] o);
  typedef enum logic [1:0] { E0, E1 } e_t;
  function automatic e_t [N*2-1:0] f(e_t [N*2-1:0] in);
    e_t [N*2-1:0] r;
    r = in;
    return r;
  endfunction
  assign o = f(a);
endmodule
