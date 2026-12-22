interface inner;
  logic n;
endinterface
interface bif;
  logic q;
  for (genvar k = 0; k < 2; k++) begin : f
    logic fv;
  end
endinterface
module top;
  bif b();
endmodule
