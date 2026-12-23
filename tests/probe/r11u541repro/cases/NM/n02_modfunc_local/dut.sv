// rank 15 face A, the module form: a module function's local of a module typedef.
module dut (input logic [31:0] a, output logic [31:0] o);
  typedef logic [31:0] w_t;
  function automatic w_t f(input w_t a);
    automatic w_t s;
    s = 32'h11111111;
    f = s ^ a;
  endfunction
  assign o = f(a);
endmodule
