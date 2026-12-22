interface bif;
  logic clk;
endinterface
interface hold;
  bif b();
  if (1) begin : g
    logic gv;
  end
endinterface
module top;
  hold h();
endmodule
