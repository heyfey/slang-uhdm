interface oh #(parameter int WIDTH = 2);
  if (WIDTH == 2) begin : g
    function automatic logic [WIDTH-1:0] f(logic [1:0] bits);
      logic [WIDTH-1:0] t;
      t = bits;
      return t;
    endfunction
  end
endinterface
module top(input logic [1:0] a, output logic [1:0] y);
  oh #(.WIDTH(2)) u();
  assign y = u.g.f(a);
endmodule
