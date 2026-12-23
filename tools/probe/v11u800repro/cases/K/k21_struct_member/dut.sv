module m(input logic [7:0] a, output logic [31:0] o);
  typedef struct packed { logic [31:0] v; } s_t;
  s_t s;
  assign s.v = f(a);
  assign o = s.v;
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o);
  m u0(.a(a), .o(o));
endmodule
