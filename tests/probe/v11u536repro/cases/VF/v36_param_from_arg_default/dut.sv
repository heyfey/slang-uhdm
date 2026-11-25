module top #(parameter int W = 8)(input logic [W-1:0] a, output logic [W-1:0] y);
  function automatic logic [W-1:0] f(logic [W-1:0] x);
    localparam int HALF = W / 2;
    localparam int UPW = HALF + 1;
    logic [UPW-1:0] up;
    up = UPW'(x[HALF-1:0]) + UPW'(1);
    return {x[W-1:HALF], up[HALF-1:0]};
  endfunction
  assign y = f(a);
endmodule
