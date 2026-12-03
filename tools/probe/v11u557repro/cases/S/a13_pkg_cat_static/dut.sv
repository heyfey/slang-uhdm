package p;
  function logic [3:0] f(input logic [3:0] n);
    logic [3:0] t;
    t = n + 4'd1;
    return t;
  endfunction
  localparam logic [3:0] P = {f(4'd1), 4'h5};
endpackage
module top(output logic [3:0] y);
  assign y = p::P;
endmodule
