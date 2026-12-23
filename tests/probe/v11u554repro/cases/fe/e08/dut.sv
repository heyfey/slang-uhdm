// an ascending range [0:N-1]
module dut #(parameter int N = 3) (input logic [0:N-1][1:0] a, output logic [0:N-1][1:0] o);
  typedef enum logic [1:0] { E0, E1 } e_t;
  function automatic e_t [0:N-1] f(e_t [0:N-1] in);
    e_t [0:N-1] r;
    r = in;
    return r;
  endfunction
  assign o = f(a);
endmodule
