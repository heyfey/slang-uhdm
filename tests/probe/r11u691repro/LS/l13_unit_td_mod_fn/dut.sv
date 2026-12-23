typedef logic [31:0] w_t;
module dut (input w_t a, output w_t b);
  function automatic w_t f(input w_t a);
    automatic w_t s;
    s = 32'h11111111;
    return s ^ a;
  endfunction
  assign b = f(a);
endmodule
