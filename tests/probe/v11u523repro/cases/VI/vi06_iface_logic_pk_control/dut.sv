interface l_if;
  logic [1:0][3:0] x;
endinterface
module top(input logic [3:0] d, output logic [7:0] o);
  l_if f();
  assign f.x = {d, ~d};
  assign o = f.x;
endmodule
