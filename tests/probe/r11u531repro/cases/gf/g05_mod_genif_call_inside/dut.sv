module m #(parameter int W = 2) (input logic [W-1:0] a, output logic [W-1:0] y);
  if (W > 1) begin : g
    function automatic logic [W-1:0] f(logic [W-1:0] b);
      return ~b;
    endfunction
    assign y = f(a);
  end
endmodule
module top (input logic [1:0] a, output logic [1:0] y);
  m #(.W(2)) u (.a, .y);
endmodule
