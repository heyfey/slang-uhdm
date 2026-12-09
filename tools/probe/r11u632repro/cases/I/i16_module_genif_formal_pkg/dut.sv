package p; parameter int PW = 2; endpackage
module top (input logic [1:0] a, output logic [1:0] y);
  if (1) begin : g
    function automatic logic [p::PW-1:0] f(logic [p::PW-1:0] bits);
      return bits;
    endfunction
    assign y = f(a);
  end
endmodule
