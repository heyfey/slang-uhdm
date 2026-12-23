// whole-fill function g called from an always_comb if arm (first use) and as a cont-assign rhs
module dut(input logic c, input logic [7:0] s, output logic [7:0] y, output logic [7:0] z);
  always_comb begin
    if (c) y = g(s);
    else y = 8'd0;
  end
  function automatic logic [7:0] g(input logic [7:0] i);
    logic [7:0] b;
    b = '1;
    return b & i;
  endfunction
  assign z = g(s);
endmodule
