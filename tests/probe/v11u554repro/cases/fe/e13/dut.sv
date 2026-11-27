// an enum packed array in a function of a twice-instantiated module with different N
module sub #(parameter int N = 2) (input logic [N-1:0][1:0] a, output logic [N-1:0][1:0] o);
  typedef enum logic [1:0] { E0, E1 } e_t;
  function automatic e_t [N-1:0] f(e_t [N-1:0] in);
    e_t [N-1:0] r;
    r = in;
    return r;
  endfunction
  assign o = f(a);
endmodule
module dut (input logic [1:0][1:0] a, input logic [4:0][1:0] b, output logic [1:0][1:0] o, output logic [4:0][1:0] p);
  sub #(2) u0 (.a(a), .o(o));
  sub #(5) u1 (.a(b), .o(p));
endmodule
