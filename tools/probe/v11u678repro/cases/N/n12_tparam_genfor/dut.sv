interface T #(parameter int W = 3, parameter logic [1:0] K = 2'b10);
  logic [W-1:0] x;
endinterface
interface I #(parameter P = 4) (T t);
  logic [P-1:0] d;
endinterface
module c (I i, output logic y);
  assign y = i.d[0] ^ i.t.x[0];
endmodule
module top (output logic [2:0] y);
  T #(.W(5)) tt ();
  I #(.P(6)) u (.t(tt));
  for (genvar g = 0; g < 3; g++) begin : gl
    c c0 (.i(u), .y(y[g]));
  end
endmodule
