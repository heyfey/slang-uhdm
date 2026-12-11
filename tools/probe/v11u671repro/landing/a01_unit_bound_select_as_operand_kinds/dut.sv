parameter int unsigned ZB = 2;
parameter int unsigned RB = 4;
parameter bit [15:0] RV = 16'h1234;
module top(input logic a, input logic [15:0] w, output logic [7:0] y, output logic [7:0] z, output logic [7:0] q, output logic [7:0] r);
  function automatic logic [7:0] f(input logic [3:0] v);
    return {4'h0, v};
  endfunction
  if (1) begin : g
    assign y = a ? {4'h0, RV[ZB +: RB]} : 8'h0;
    assign z = f(w[ZB +: RB]);
    assign q = {2{w[ZB + 3:ZB]}};
    assign r = ~w[ZB +: 8];
  end else begin : h
    assign y = {4'h0, RV[ZB +: RB]};
    assign z = 8'h0;
    assign q = 8'h0;
    assign r = 8'h0;
  end
endmodule
