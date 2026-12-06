typedef struct packed { logic [3:0] a; } cfg_t;
interface bif #(parameter int W = 4, parameter cfg_t C = '{a: 4'd1});
  logic [W-1:0] d;
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.W(6), .C('{a: 4'd2})) M();
  bif #(.W(8), .C('{a: 4'd3})) N();
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
