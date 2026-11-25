typedef struct packed { logic [1:0] a; logic b; } s_t;
module sub #(parameter type T = s_t) (input logic [5:0] d, output logic [2:0] y);
  function automatic logic [2:0] pick(T [1:0] v); return v[1]; endfunction
  assign y = pick(d);
endmodule
module dut(input logic [5:0] d, output logic [2:0] y0);
  sub u0(.d(d), .y(y0));
endmodule
