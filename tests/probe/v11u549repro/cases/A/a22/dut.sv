// a whole-fill function called inside another function's runtime if arm, both cont-assign rhs
module dut(input logic [7:0] s, output logic [7:0] y, output logic [7:0] z);
  function automatic logic [7:0] f(input logic [7:0] k);
    if (k[0]) return h(k);
    return 8'd0;
  endfunction
  function automatic logic [7:0] h(input logic [7:0] i);
    logic [7:0] b;
    b = '1;
    return b ^ i;
  endfunction
  assign y = f(s);
  assign z = h(s);
endmodule
