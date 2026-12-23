interface oh #(parameter int WIDTH = 2);
    function automatic logic [WIDTH-1:0] f(logic [WIDTH-1:0] bits);
      return bits;
    endfunction
endinterface
module top(input logic [1:0] a, output logic [1:0] y);
  oh #(.WIDTH(2)) u();
  assign y = u.f(a);
endmodule
