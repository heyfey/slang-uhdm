module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  for (genvar j = 0; j < 3; j++) begin : g
    function automatic logic [W-1:0] f(logic [W-1:0] x);
      return x + j;
    endfunction
    if (j == 0) begin : h
      assign o = f(i);
    end
  end
endmodule
