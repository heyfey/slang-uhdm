interface oh #(parameter int W = 2);
  if (W > 1) begin : g
    function automatic logic [W-1:0] f(logic [W-1:0] b);
      return ~b;
    endfunction
  end
endinterface
module top (input logic [1:0] a, output logic [1:0] y);
  oh #(.W(2)) u ();
  assign y = u.g.f(a);
endmodule
