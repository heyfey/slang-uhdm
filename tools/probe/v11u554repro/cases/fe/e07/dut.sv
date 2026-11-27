// a bound with $clog2 (a call: the law abstains)
module dut #(parameter int N = 8) (input logic [$clog2(N)-1:0][1:0] a, output logic [$clog2(N)-1:0][1:0] o);
  typedef enum logic [1:0] { E0, E1 } e_t;
  function automatic e_t [$clog2(N)-1:0] f(e_t [$clog2(N)-1:0] in);
    e_t [$clog2(N)-1:0] r;
    r = in;
    return r;
  endfunction
  assign o = f(a);
endmodule
