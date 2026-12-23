module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  if (1) begin : g
    function automatic logic [W-1:0] f(logic [W-1:0] x);
      return x << W;
    endfunction
    assign o = f(i);
  end
endmodule
