interface oh #(parameter int WIDTH = 2);
  if (WIDTH == 2) begin : g
    task automatic t(input logic [WIDTH-1:0] bits, output logic [WIDTH-1:0] o);
      o = bits;
    endtask
  end
endinterface
module top(input logic [1:0] a, output logic [1:0] y);
  oh #(.WIDTH(2)) u();
  always_comb u.g.t(a, y);
endmodule
