// § userCallArgRaises779v
module top #(parameter A = 8'h3c, parameter B = 8'h0f) (input logic [7:0] x, output logic [7:0] o);
  function automatic logic [7:0] g(input logic [7:0] v);
    return v + 8'd1;
  endfunction
  assign o = (g(B) & A[1]) | x[0];
endmodule
