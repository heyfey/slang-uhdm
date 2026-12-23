module m(input logic [7:0] a, output logic [31:0] o);
  typedef enum int {A=0, B=1} e_t;
  assign o = f(a);
  function automatic e_t f(logic [7:0] address);
    return e_t'(1'b1);
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o);
  m u0(.a(a), .o(o));
endmodule
