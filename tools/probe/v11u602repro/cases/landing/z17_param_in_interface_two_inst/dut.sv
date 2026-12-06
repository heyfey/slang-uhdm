interface bus #(parameter N = 2) ();
  localparam logic [-N:-1] P = '1;
  logic [N-1:0] v;
  assign v = P;
endinterface
module top(output logic [7:0] y);
  bus #(.N(2)) b1();
  bus #(.N(4)) b2();
  assign y = b1.v + b2.v;
endmodule
