interface inner;
  logic n;
endinterface
interface bif;
  inner in();
  for (genvar k = 0; k < 2; k++) begin : f
    logic fv;
  end
endinterface
module top;
  bif b();
endmodule
