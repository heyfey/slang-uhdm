module top(input logic [3:0] c, output logic [3:0] o, output logic [3:0] p);
  for (genvar i = 0; i < 4; i++) begin : g
    assign o[i] = {2{c}}[i + 2];
  end
  function automatic logic [3:0] f(input logic [3:0] v, input int k);
    return {2{v}}[k +: 4];
  endfunction
  assign p = f(c, 2);
endmodule
