module m(input logic [7:0] a, output logic [31:0] o);
  typedef struct packed signed { logic [15:0] h, l; } s_t;
  s_t x;
  assign x = f(a);
  assign o = x;
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o);
  m u0(.a(a), .o(o));
endmodule
