package p;
  parameter Q = 2;
  typedef logic [Q + 'd1 : 0] q_t;
endpackage
interface ifc;
  logic ['d3 + 'd1 : 0] s;
endinterface
module top(input logic ['d2 + 'd1 : 0] i);
  typedef struct packed { logic ['d1 + 'd2 : 0] a; } s_t;
  s_t st;
  p::q_t q;
  ifc ii();
  function automatic logic ['d2 + 'd2 : 0] f(input logic ['d1 + 'd1 : 0] x);
    logic ['d2 + 'd3 : 0] t;
    t = x;
    return t;
  endfunction
  for (genvar g = 0; g < 3; g++) begin : gl
    logic [g + 'd1 : 0] w;
  end
  logic [3:0] arr ['d1 + 'd1 : 0];
endmodule
