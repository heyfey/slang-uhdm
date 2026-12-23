// two packed dimensions of an enum in a function
module dut #(parameter int N = 2) (input logic [N-1:0][1:0][1:0] a, output logic [N-1:0][1:0][1:0] o);
  typedef enum logic [1:0] { E0, E1 } e_t;
  function automatic e_t [N-1:0][1:0] f(e_t [N-1:0][1:0] in);
    e_t [N-1:0][1:0] r;
    r = in;
    return r;
  endfunction
  assign o = f(a);
endmodule
