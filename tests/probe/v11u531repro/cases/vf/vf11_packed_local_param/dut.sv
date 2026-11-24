module top #(parameter int unsigned R = 4) (input logic [31:0] d, output logic [31:0] o);
  function automatic logic [31:0] f(input logic [31:0] x);
    logic [R-1:0] p;
    p = x;
    return p;
  endfunction
  assign o = f(d);
endmodule
