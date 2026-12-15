package p;
  function automatic logic [31:0] f(logic [31:0] state_in);
    logic [31:0] state_out;
    for (int k = 0; k < 8; k++) begin
      state_out[k*4  +: 4] = state_in[k*4  +: 4];
    end
    return state_out;
  endfunction : f
endpackage
module top (input logic [31:0] a, output logic [31:0] y);
  for (genvar l = 0; l < 2; l++) begin : g
    logic [31:0] t;
    assign t = p::f(a);
  end
  assign y = g[0].t;
endmodule
