typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module sub (input l2_t i, output logic [7:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] x, output logic [7:0] o);
  function automatic l2_t fix(l2_t p); return p; endfunction
  sub u(.i(fix(l2_t'{x, 4'd0})), .o(o));
endmodule
