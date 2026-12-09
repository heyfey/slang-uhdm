interface oh #(parameter int WIDTH = 2);
  localparam int L = WIDTH;
  if (WIDTH == 2) begin : g
    function automatic logic [L-1:0] f(logic [L-1:0] bits);
      return bits;
    endfunction
  end
endinterface
module top(input logic [1:0] a, output logic [1:0] y);
  oh #(.WIDTH(2)) u();
  assign y = u.g.f(a);
endmodule
