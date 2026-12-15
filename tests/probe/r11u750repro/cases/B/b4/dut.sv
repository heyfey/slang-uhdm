package p;
  function automatic logic [7:0] f(logic [7:0] a);
    logic [7:0] o;
    for (int k = 0; k < 8; k++) begin
      o[k] = a[7-k];
    end
    return o;
  endfunction
endpackage
module top(input logic [7:0] a, output logic [7:0] y);
  assign y = p::f(8'h5);
endmodule
