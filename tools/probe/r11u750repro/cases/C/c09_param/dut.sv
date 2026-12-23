package p;
  function automatic logic [31:0] f(logic [31:0] state_in);
    logic [31:0] state_out;
    for (int k = 0; k < 8; k++) begin
      state_out[k*4  +: 4] = state_in[k*4  +: 4];
    end
    return state_out;
  endfunction : f
endpackage
module top (input logic [31:0] a, input logic s, output logic [31:0] y);
  localparam logic [1:0][31:0] D = {32'h12345678, 32'h9abcdef0};
  assign y = p::f(D[0][31:0]);
endmodule
