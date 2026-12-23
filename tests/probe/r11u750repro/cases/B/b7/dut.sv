package p;
  function automatic logic [31:0] f(logic [31:0] state_in, logic [15:0][3:0] sbox4);
    logic [31:0] state_out;
    for (int k = 0; k < 32/4; k++) begin
      state_out[k*4  +: 4] = sbox4[state_in[k*4  +: 4]];
    end
    return state_out;
  endfunction : f
endpackage
module top (input logic [31:0] a, input logic [63:0] s, output logic [31:0] y);
  assign y = p::f(a, s);
endmodule
