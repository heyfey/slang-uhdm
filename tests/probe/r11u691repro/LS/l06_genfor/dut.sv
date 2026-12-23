package pk;
typedef logic [31:0] w_t;
function automatic w_t f(input w_t a);
  automatic w_t s;
  s = 32'h11111111;
  return s ^ a;
endfunction
endpackage
module dut import pk::*; (input w_t a, output w_t [2:0] b);
  for (genvar g = 0; g < 3; g++) begin : gg
    assign b[g] = f(a);
  end
endmodule
