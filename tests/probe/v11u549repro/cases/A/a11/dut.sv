// nested if arms, parameter outer, runtime inner, then a whole fill after
module dut #(parameter int P = 2) (input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    b = '0;
    if (P > 1) begin
      if (i[1]) b = '1;
    end
    return b;
  endfunction
  assign y = f(s);
endmodule
