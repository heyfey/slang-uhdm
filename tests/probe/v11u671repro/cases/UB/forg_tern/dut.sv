parameter int unsigned ZB = 2;
parameter int unsigned RB = 4;
module top #(parameter int K = 1) (input logic a, input logic [15:0] w, output logic [3:0] y);
  function automatic logic [3:0] f(input logic [3:0] v);
    return v;
  endfunction
  for (genvar i = 0; i < 1; i++) begin : g
    assign y = a ? w[ZB +: RB] : 4'h0;
  end
endmodule
