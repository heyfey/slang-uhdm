package pk;
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
  function automatic logic [7:0] f(logic [7:0] b, logic [7:0] m [2]);
    return b ^ m[0] ^ m[1];
  endfunction
endpackage
module leaf import pk::*; (input logic [7:0] d, output logic [7:0] o);
  assign o = f(d, T);
endmodule
module top(input logic [7:0] d, output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u(d, o[i]);
  end
endmodule
