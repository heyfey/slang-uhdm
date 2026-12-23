module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [7:0] y);
  function automatic logic [3:0] mix(input logic [3:0] v, input logic [3:0] w);
    return v ^ w;
  endfunction
  for (genvar g = 0; g < 2; g++) begin : gl
    child u(.i(mix(a, b)), .o(y[4*g +: 4]));
  end
endmodule
