interface bif;
  logic clk;
endinterface
interface mid;
  bif b();
endinterface
interface hold;
  mid m();
endinterface
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    hold h();
  end
endmodule
