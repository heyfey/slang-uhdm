module dut(input logic [15:0] x, input logic [3:0] z, output logic [3:0] y [2]);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t st;
  assign st = x[7:0];
  function automatic logic [3:0] f(input logic [3:0] v); return v; endfunction
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = 4'({x[s], x[s+1], z[1:0]});
  end
endmodule
