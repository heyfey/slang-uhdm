interface bif #(parameter int W = 2);
  logic [W-1:0] d;
endinterface
interface hold;
  bif #(.W(4)) a();
  bif b();
  logic q;
  assign q = a.d[0];
endinterface
module top;
  hold h();
endmodule
