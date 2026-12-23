module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  typedef struct packed { logic [N-1:0] a; logic [N-1:0][2:0] b; } s_t;
  function automatic bit [N-1:0][3:0] f(int n);
    s_t l;
    l = '0;
    return l;
  endfunction
  localparam bit [N-1:0][3:0] P = f(N);
  assign y = P;
endmodule
module dut(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(A)) u(.y(y));
endmodule
