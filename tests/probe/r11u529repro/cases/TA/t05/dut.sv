package pk;
  typedef int unsigned arr_t [3];
  function automatic int unsigned sum3(input int unsigned a);
    arr_t v;
    for (int i = 0; i < 3; i++) v[i] = a + i;
    return v[0] + v[1] + v[2];
  endfunction
endpackage
module top (input logic [31:0] d, output logic [31:0] o);
  assign o = pk::sum3(d);
endmodule
