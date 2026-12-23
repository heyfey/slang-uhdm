// a bound that is a bare localparam reference (no operation)
module dut #(parameter int N = 4) (input logic [N-1:0][1:0] a, output logic [N-1:0][1:0] o);
  localparam int M = N - 1;
  typedef enum logic [1:0] { E0, E1 } e_t;
  function automatic e_t [M:0] f(e_t [M:0] in);
    e_t [M:0] r;
    r = in;
    return r;
  endfunction
  assign o = f(a);
endmodule
