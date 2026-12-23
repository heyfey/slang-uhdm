// a function declared inside a generate if, whole fill and an if arm
module dut #(parameter int P = 1) (input logic [7:0] s, output logic [7:0] y);
  if (P == 1) begin : g
    function automatic logic [7:0] f(input logic [7:0] i);
      logic [7:0] b;
      b = '1;
      if (i[0]) b = '0;
      return b;
    endfunction
    assign y = f(s);
  end
endmodule
