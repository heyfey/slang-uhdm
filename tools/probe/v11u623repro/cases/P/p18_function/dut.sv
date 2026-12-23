module top (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  typedef logic [3:0] arr_t [2];
  for (genvar q = 0; q < 2; q++) begin : gq
    function automatic arr_t f(input logic [127:0] v, input logic [3:0] w);
      return '{v[q*4+1 +: 4], w};
    endfunction
    assign o[q] = f(a_i, b_i);
  end
endmodule
