interface ifc(input logic clk);
  for (genvar k = 0; k < 1; k = k + 1) begin : gen
    (* keep *)
    logic a;
  end
endinterface

module top(input logic clk, input logic i, output logic q);
  ifc u(.clk(clk));
  assign u.gen[0].a = i;
  assign q = u.gen[0].a;
endmodule
