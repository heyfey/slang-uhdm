package p;
  function automatic logic [31:0] f(logic [31:0] state_in);
    logic [31:0] state_out;
    for (int k = 0; k < 8; k++) begin
      state_out[k*4  +: 4] = state_in[k*4  +: 4];
    end
    return state_out;
  endfunction : f
endpackage
module top #(parameter int I = 0) (input logic [31:0] a, input logic s, output logic [31:0] y);
  logic [2:0][31:0] d;
  assign d[0] = a;
  assign y = p::f(d[I][31:0]);
endmodule
